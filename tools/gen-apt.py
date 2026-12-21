#!/usr/bin/env python3
"""Generate the Debian/Ubuntu part of this repository from what php-repos.clouding.io really publishes.

For every release and PHP version it reads the public APT indexes (Sources, Packages) and the source packages in the
pool, and writes <out>/{ubuntu,debian}/<release>/php<version>/: our debian/ directory, the exact difference from the
Sury source package it started from, and a README (source, every change, shared libraries, rebuild, tests).
Needs dpkg-dev (dpkg-source). usage: gen-apt.py <out-dir> <sury-sources-dir> [<backports-dir>]
  <sury-sources-dir>/bases.tsv maps each release and package version to its verified Sury .dsc.
  <backports-dir>/<release>/php<v>/backports-used.txt   optional: release backports used during the build
"""
import csv, gzip, json, os, re, shutil, subprocess, sys, tempfile, urllib.request

REPO = 'https://php-repos.clouding.io'
OUT, SURY = sys.argv[1], sys.argv[2]; BPD = sys.argv[3] if len(sys.argv) > 3 else None
CACHE = os.path.join(OUT, '.cache'); os.makedirs(CACHE, exist_ok=True)
VERS = ['4.4', '5.6', '7.0', '7.1', '7.2', '7.3', '7.4', '8.0', '8.1', '8.2', '8.3', '8.4', '8.5']
DISTS = {  # codename: (os, title, kind, copy-of, container image, build script, release argument)
    'precise': ('ubuntu', 'Ubuntu 12.04 LTS (Precise)', 'copy', 'wheezy', 'ubuntu:12.04', None, None),
    'trusty': ('ubuntu', 'Ubuntu 14.04 LTS (Trusty)', 'built', None, 'ubuntu:14.04', 'build-distro.sh', '14.04'),
    'xenial': ('ubuntu', 'Ubuntu 16.04 LTS (Xenial)', 'built', None, 'ubuntu:16.04', 'build-distro.sh', '16.04'),
    'bionic': ('ubuntu', 'Ubuntu 18.04 LTS (Bionic)', 'built', None, 'ubuntu:18.04', 'build-distro.sh', '18.04'),
    'focal': ('ubuntu', 'Ubuntu 20.04 LTS (Focal)', 'built', None, 'ubuntu:20.04', 'build-distro.sh', '20.04'),
    'jammy': ('ubuntu', 'Ubuntu 22.04 LTS (Jammy)', 'mirror', None, 'ubuntu:22.04', None, None),
    'noble': ('ubuntu', 'Ubuntu 24.04 LTS (Noble)', 'mirror', None, 'ubuntu:24.04', None, None),
    'resolute': ('ubuntu', 'Ubuntu 26.04 LTS (Resolute)', 'built', None, 'ubuntu:26.04', 'build-distro.sh', '26.04'),
    'wheezy': ('debian', 'Debian 7 (Wheezy)', 'built', None, 'debian/eol:wheezy', 'build-wheezy.sh', 'debian7'),
    'jessie': ('debian', 'Debian 8 (Jessie)', 'copy', 'trusty', 'debian/eol:jessie', None, None),
    'stretch': ('debian', 'Debian 9 (Stretch)', 'copy', 'xenial', 'debian/eol:stretch', None, None),
    'buster': ('debian', 'Debian 10 (Buster)', 'copy', 'bionic', 'debian/eol:buster', None, None),
    'bullseye': ('debian', 'Debian 11 (Bullseye)', 'mirror', None, 'debian:bullseye', None, None),
    'bookworm': ('debian', 'Debian 12 (Bookworm)', 'mirror', None, 'debian:bookworm', None, None),
    'trixie': ('debian', 'Debian 13 (Trixie)', 'mirror', None, 'debian:trixie', None, None),
}
HTTP_ONLY = ('precise', 'wheezy', 'trusty', 'jessie', 'xenial', 'stretch')
BASES = {}
with open(os.path.join(SURY, 'bases.tsv'), newline='') as bindings:
    for row in csv.DictReader(bindings, delimiter='\t'):
        BASES[row['suite'], row['source'], row['published']] = row['base_dsc']
EDITED = set()
metadata = os.path.join(SURY, '..', 'EDITED-METADATA.tsv')
if os.path.isfile(metadata):
    with open(metadata, newline='') as bindings:
        EDITED.update(row['original_name'] for row in csv.DictReader(bindings, delimiter='\t'))

def fetch(path):
    """file from the public repository, cached"""
    c = os.path.join(CACHE, path.strip('/').replace('/', '_'))
    if not os.path.exists(c):
        with urllib.request.urlopen(REPO + path, timeout=300) as r, open(c + '.tmp', 'wb') as f: shutil.copyfileobj(r, f)
        os.rename(c + '.tmp', c)
    return c

def stanzas(path):
    raw = open(path, 'rb').read(); raw = gzip.decompress(raw) if path.endswith('.gz') else raw
    for block in raw.decode('utf-8', 'replace').split('\n\n'):
        h, k = {}, None
        for l in block.splitlines():
            if l[:1] in (' ', '\t') and k: h[k] += '\n' + l.strip()
            elif ':' in l: k, v = l.split(':', 1); h[k] = v.strip()
        if h: yield h

def index(dist, comp, kind):
    p = '/%s/dists/%s/%s/%s' % (DISTS[dist][0], dist, comp, 'source/Sources.gz' if kind == 'src' else 'binary-amd64/Packages.gz')
    try: return list(stanzas(fetch(p)))
    except Exception: return []

def php_src(dist, v):
    """PHP's own source package in component php<v> (the component also holds the PECL extension sources)"""
    return [s for s in index(dist, 'php' + v, 'src') if s['Package'] == 'php' + v or (v == '4.4' and s['Package'].startswith('php4'))]

def pecl_names(dist):
    """source packages of the PECL extensions published in this suite's phpX.Y components"""
    return set(s['Package'] for v in VERS for s in index(dist, 'php' + v, 'src')) - set(s['Package'] for v in VERS for s in php_src(dist, v))

def sh(*a): return subprocess.run(a, capture_output=True).stdout.decode('utf-8', 'replace')

def source_dir(dist, comp, src):
    """download one published source package and unpack it without applying its patches"""
    os_ = DISTS[dist][0]; d = tempfile.mkdtemp(dir=CACHE)
    files = [l.split()[2] for l in src.get('Files', '').splitlines() if len(l.split()) == 3]
    for f in files: shutil.copy(fetch('/%s/%s/%s' % (os_, src['Directory'], f)), os.path.join(d, f))
    dsc = [f for f in files if f.endswith('.dsc')][0]
    sh('dpkg-source', '--no-check', '-x', '--skip-patches', os.path.join(d, dsc), d + '/s')
    if EDITED.intersection(files):
        changelog = os.path.join(d, 's', 'debian', 'changelog')
        with open(changelog, 'rb') as stream:
            content = stream.read()
        content = re.sub(rb'[A-Za-z0-9._%+-]+@clouding\.io\b', b'soporte@clouding.io', content, flags=re.I)
        with open(changelog, 'wb') as stream:
            stream.write(content)
    return d, d + '/s', files

def our_entries(changelog):
    """our changelog entries: the newest entries whose version carries +cldn"""
    out = []
    for e in re.split(r'\n(?=\S+ \()', open(changelog, encoding='utf-8', errors='replace').read()):
        if 'cldn' not in e.split('\n', 1)[0]: break
        out.append(e.strip())
    return '\n\n'.join(out) + '\n'

def series(debian):
    p = os.path.join(debian, 'patches/series')
    return [l.strip() for l in open(p)] if os.path.exists(p) else []

def libtable(dist, comp, depnames, srcname):
    rows = []
    for h in sorted(index(dist, comp, 'bin'), key=lambda h: h['Package']):
        if h.get('Source', h['Package']).split()[0] != srcname: continue
        cols = ([], [], [])
        for alt in re.split(r',\s*', (h.get('Pre-Depends', '') + ', ' + h.get('Depends', '')).strip(', ')):
            names = [a.split()[0] for a in alt.split('|') if a.strip()]
            if not names or not any(n.startswith('lib') or n.startswith('php-cldn-') for n in names): continue
            if any(n.startswith(('libapache2-mod-php', 'libphp')) for n in names): continue
            i = 2 if names[0].startswith('php-cldn-') else 1 if names[0] in depnames else 0
            cols[i].append(alt.replace('|', ' or '))
        rows.append('| `%s` | %s | %s | %s |' % (h['Package'], *('<br>'.join(c) or '-' for c in cols)))
    return '\n'.join(['| binary package | from the release | rebuilt by us (`deps` component) | private copy (`php-cldn-*`) |', '|---|---|---|---|'] + rows)

def write(path, text):
    if path.endswith('.diff'):
        content = text if text.endswith('\n') else text + '\n'
    else:
        content = text.rstrip() + '\n'
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8', newline='') as stream:
        stream.write(content)

def copytree(src, dst):
    if os.path.isdir(dst): shutil.rmtree(dst)
    shutil.copytree(src, dst, symlinks=True)

def ddir(dist): return os.path.join(OUT, DISTS[dist][0], dist)
def link(dist, v): return '../../../%s/%s/php%s/' % (DISTS[dist][0], dist, v)

depnames = {d: set(h['Package'] for h in index(d, 'deps', 'bin')) for d in DISTS}

def suite_line(dist, v):
    return 'deb %shttp%s://php-repos.clouding.io/%s %s php%s deps' % ('[arch=amd64] ' if dist in ('precise', 'wheezy') else '', '' if dist in HTTP_ONLY else 's', DISTS[dist][0], dist, v)

def php_built(dist, v):
    srcs = php_src(dist, v)
    if not srcs: return None
    s = srcs[0]; ver = s['Version']; D = os.path.join(ddir(dist), 'php' + v)
    t, src, files = source_dir(dist, 'php' + v, s); copytree(src + '/debian', D + '/debian')
    ours = our_entries(src + '/debian/changelog')
    base = None; added = removed = []
    base_dsc = BASES.get((dist, s['Package'], ver))
    if v == '4.4':
        added = [p for p in series(src + '/debian') if p and not p.startswith('#')]
    if base_dsc:
        t2 = tempfile.mkdtemp(dir=CACHE)
        subprocess.run(['dpkg-source', '--no-check', '-x', '--skip-patches',
                        os.path.join(SURY, s['Package'], base_dsc), t2 + '/s'], capture_output=True, check=True)
        base = base_dsc[:-4].split('_', 1)[1]
        dif = sh('diff', '-ruN', '-x', 'changelog', t2 + '/s/debian', src + '/debian')
        write(D + '/CHANGES-vs-sury.diff', dif.replace(t2 + '/s/debian', 'sury/debian').replace(src + '/debian', 'cldn/debian'))
        a, b = series(t2 + '/s/debian'), series(src + '/debian')
        added = [p for p in b if p not in a and p and not p.startswith('#')]; removed = [p for p in a if p not in b and p and not p.startswith('#')]
        shutil.rmtree(t2)
    shutil.rmtree(t)
    bpt = ''
    if BPD and os.path.exists('%s/%s/php%s/backports-used.txt' % (BPD, dist, v)): bpt = open('%s/%s/php%s/backports-used.txt' % (BPD, dist, v)).read().strip()
    sums = '\n'.join('%s  %s' % (l.split()[0], l.split()[2]) for l in s.get('Checksums-Sha256', '').splitlines() if len(l.split()) == 3)
    title = DISTS[dist][1]
    copies = [c for c, x in DISTS.items()
              if x[2] == 'copy' and x[3] == dist and (c, v) != ('jessie', '4.4')]
    L = ['# PHP %s for %s' % (v, title), '', 'Published version: `%s`' % ver, '', '```', suite_line(dist, v), '```', '']
    if copies: L += ['The same source and binary packages are also published, unchanged, for %s.' % ', '.join('[%s](%s)' % (DISTS[c][1], link(c, v)) for c in copies), '']
    L += ['## Source', '']
    if base:
        L += [f"Ondřej Surý's source package `{s['Package']} {base}` is the packaging base. "
              'The difference in `debian/` is in [`CHANGES-vs-sury.diff`](CHANGES-vs-sury.diff) '
              '(changelog excluded). The base source is kept in '
              f"[`sources/sury/{s['Package']}/`](../../../sources/sury/{s['Package']}/).", '']
    elif v == '4.4':
        L += ['PHP 4.4.9, from the Debian php4 source package (see the changelog below).', '']
    else:
        L += ['A source comparison requires a verified Sury base for this published version.', '']
    L += ['Our source package, as published (all its files are in [`sources/apt/%s/`](../../../sources/apt/%s/)):' % (s['Package'], s['Package']), '', '```', sums, '```', '',
          'Our complete `debian/` directory is in [`debian/`](debian/) (patches not applied: `debian/patches/series` lists them in order).', '',
          '## What we changed, exactly', '', 'Our changelog entries. Each one names every change and the reason for it:', '', '```', ours.rstrip(), '```', '']
    if EDITED.intersection(files):
        L += ['The checksums above describe the byte-exact originals on php-repos.clouding.io. '
              'The Git copies with edited metadata are listed in '
              '[`sources/EDITED-METADATA.tsv`](../../../sources/EDITED-METADATA.tsv).', '']
    if added: L += ['Patches in `debian/patches/series`:' if v == '4.4' else 'Patches we added to `debian/patches/series`:', ''] + ['- [`%s`](debian/patches/%s)' % (p, p) for p in added] + ['']
    if removed: L += ["Patches of Sury's series we do not apply:", ''] + ['- `%s`' % p for p in removed] + ['']
    if bpt: L += ['Build tools taken from the release\'s official `-backports` pocket during the build:', '', '```', bpt, '```', '']
    L += ['## Shared libraries', '',
          "What each binary package links against, from its `Depends` field (generated by `dpkg-shlibdeps` from the real ELF dependencies of the built files):", '',
          "- **from the release**: the distribution's own library packages, unchanged;",
          "- **rebuilt by us**: newer library packages from this suite's `deps` component, documented in [`../deps/`](../deps/);",
          "- **private copy**: `php-cldn-*` packages, installed under `/usr/lib/php-cldn/<library>` and found only through these packages' RPATH. They are not registered with the dynamic linker and do not replace the release's own library.", '',
          libtable(dist, 'php' + v, depnames[dist], s['Package']), '',
          "A library that appears in no column is compiled into PHP itself: PHP's bundled copies (for example PCRE, GD, zip) or a *private static* copy (zlib, SQLite), as the changelog above says for this release.", '',
          '## How to rebuild', '']
    if DISTS[dist][5]:
        L += ['With Docker, from the root of this repository:', '', '```sh',
          'build/debian/fetch-inputs.sh %s php%s     # prepares work/: Sury\'s source, the deps packages, private libraries, static sources' % (dist, v),
          'docker run --rm -v "$PWD/work:/work" %s /work/%s %s 4 php%s' % (DISTS[dist][4], DISTS[dist][5], DISTS[dist][6], v),
          'cat work/out/%s/php%s/build.exit           # 0 = success; packages in work/out/%s/php%s/packages/' % (dist, v, dist, v), '```', '',
          'To fix a new issue: put the new patch in `work/src/php%s/` as described in [`build/README.md`](../../../build/README.md#fixing-a-new-issue), rebuild, test, publish.' % v, '']
    else:
        L += ['Use the published source package above with the build dependencies specified in '
              '[`debian/control`](debian/control) for the target build environment.', '']
    L += [
          '## How it was tested', '',
          '- in a fresh `%s` container%s: every binary package installed, then [`tests/modtest.php`](../../../tests/modtest.php) run under CLI, CGI, FastCGI (`php-cgi -b`), PHP-FPM and mod_php (Apache); every extension is loaded and used;' % (DISTS[dist][4], ' and in the containers of ' + ', '.join(DISTS[c][4] for c in copies) if copies else ''),
          '- the website upgrade script for this release and version, in a fresh container: nothing installed, upgrade, second run "already up to date", installed version from php-repos.clouding.io, refusal on another release ([`tests/`](../../../tests/)).']
    write(D + '/README.md', '\n'.join(L)); return ver

def php_mirror(dist, v):
    srcs = php_src(dist, v)
    if not srcs: return None
    s = srcs[0]; D = os.path.join(ddir(dist), 'php' + v)
    write(D + '/README.md', '\n'.join(['# PHP %s for %s' % (v, DISTS[dist][1]), '', 'Published version: `%s`' % s['Version'], '', '```', suite_line(dist, v), '```', '',
        "**Not rebuilt.** Ondřej Surý's own packages (deb.sury.org) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same files with the same checksums, only the repository metadata is signed by us.", '',
        '## Shared libraries', '', "All from the release: Sury builds against the distribution's own libraries.", '',
        '## How it was tested', '', 'Like every release: in a fresh `%s` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.' % DISTS[dist][4]]))
    return s['Version']

def php_copy(dist, v):
    of = DISTS[dist][3]; srcs = php_src(dist, v)
    if not srcs: return None
    D = os.path.join(ddir(dist), 'php' + v); ver = srcs[0]['Version']
    extra = {'stretch': ["", "Difference: stretch has **its own curl build** in its `deps` component (see [`../deps/curl/`](../deps/curl/)). Xenial's libcurl3 needs xenial's `libssl1.0.0` and `libpsl0`, which stretch does not have."],
             'precise': ["", "The wheezy build already uses precise's minimum library versions (see the changelog there). The website script for precise checks installed packages with `dpkg-query ${Status}`: precise's dpkg 1.16.1 has no `${db:Status-Abbrev}`."]}.get(dist, [])
    write(D + '/README.md', '\n'.join(['# PHP %s for %s' % (v, DISTS[dist][1]), '', 'Published version: `%s`' % ver, '', '```', suite_line(dist, v), '```', '',
        'The **same source and binary packages** as [%s PHP %s](%s), copied unchanged into this suite, and tested in fresh `%s` containers too.' % (DISTS[of][1], v, link(of, v), DISTS[dist][4])] + extra +
        ['', 'The source, every change, the shared libraries and how to rebuild are documented there.']))
    return ver

def deps(dist):
    rows = []; pecl = pecl_names(dist)
    for s in sorted(index(dist, 'deps', 'src'), key=lambda s: s['Package']):
        if s['Package'] in pecl or s['Package'].startswith(('php-', 'libvirt-php')) and not s['Package'].startswith('php-cldn-') and s['Package'] != 'php-defaults': continue
        name, ver = s['Package'], s['Version']
        if DISTS[dist][2] == 'mirror' and '+cldn' not in ver:
            continue
        D = os.path.join(ddir(dist), 'deps', name)
        t, src, files = source_dir(dist, 'deps', s)
        if os.path.isdir(src + '/debian'): copytree(src + '/debian', D + '/debian')
        ours = our_entries(src + '/debian/changelog') if os.path.exists(src + '/debian/changelog') else ''
        bins = s.get('Binary', '').replace('\n', ' ')
        write(D + '/README.md', '\n'.join(['# %s %s for %s' % (name, ver, DISTS[dist][1]), '', 'Rebuilt by us, published in the `deps` component of %s. Binary packages: %s.' % (dist, ', '.join('`%s`' % b.strip() for b in bins.split(','))), '',
            '## What we changed, exactly', '', '```', ours.rstrip() or '(see debian/changelog)', '```', '', 'Our complete `debian/` directory is in [`debian/`](debian/).']))
        shutil.rmtree(t); rows.append('| [`%s`](%s/) | `%s` |' % (name, name, ver))
    if rows: write(os.path.join(ddir(dist), 'deps', 'README.md'), '\n'.join(['# Rebuilt dependencies for %s' % DISTS[dist][1], '',
        'Every non-PHP source package we rebuilt for this release (component `deps`).', '', '| source | version |', '|---|---|'] + rows))
    return len(rows)

summary = {}
for dist, x in DISTS.items():
    vs = {}; kinds = {}
    for v in VERS:
        kind = x[2]
        if (dist, v) == ('jessie', '4.4') or (kind == 'mirror' and
                any('+cldn' in s['Version'] for s in php_src(dist, v))):
            kind = 'built'
        r = {'built': php_built, 'copy': php_copy, 'mirror': php_mirror}[kind](dist, v)
        if r:
            vs[v] = r
            if kind != x[2]:
                kinds[v] = kind
    nd = deps(dist) if x[2] != 'mirror' or kinds else 0
    summary[dist] = {'kind': x[2], 'versions': vs, 'deps': nd}
    if kinds:
        summary[dist]['version_kinds'] = kinds
    print(dist, x[2], len(vs), 'versions', nd, 'deps', flush=True)
json.dump(summary, open(os.path.join(OUT, '.apt-summary.json'), 'w'), indent=1)
shutil.rmtree(CACHE, ignore_errors=True)

#!/usr/bin/env python3
"""Generate the EL/Fedora part of this repository from what php-repos.clouding.io really publishes.

For every release it reads the public repodata (primary.xml) and our source RPMs (SRPMS/), and writes
<out>/{el,fedora}/<release>/php<version>/: our spec file and patches, the exact difference from Remi's spec it started
from, and a README (source, every change, shared libraries, rebuild, tests). Needs rpm2cpio and cpio.
usage: gen-rpm.py <out-dir> <remi-srpms-dir>
  <remi-srpms-dir>/bases.tsv maps built RPM rows to their verified Remi source RPMs.
"""
import csv, gzip, json, os, re, shutil, subprocess, sys, tempfile, urllib.request
import xml.etree.ElementTree as ET

REPO = 'https://php-repos.clouding.io'
OUT, REMI = sys.argv[1], sys.argv[2]
BASES = {}
with open(os.path.join(REMI, 'bases.tsv'), newline='') as bindings:
    for row in csv.DictReader(bindings, delimiter='\t'):
        BASES[row['suite'], row['built_srpm']] = row['base_srpm']
CACHE = os.path.join(OUT, '.cache-rpm'); os.makedirs(CACHE, exist_ok=True)
NS = {'c': 'http://linux.duke.edu/metadata/common', 'r': 'http://linux.duke.edu/metadata/rpm', 'm': 'http://linux.duke.edu/metadata/repo'}
VERS = ['5.6', '7.0', '7.1', '7.2', '7.3', '7.4', '8.0', '8.1', '8.2', '8.3', '8.4', '8.5']
RELS = {  # path: (os dir, release, title, container image)
    'el/6': ('el', 'el6', 'CentOS / RHEL 6', 'centos:6'), 'el/7': ('el', 'el7', 'CentOS / RHEL 7', 'centos:7'),
    'el/8': ('el', 'el8', 'RHEL 8 / AlmaLinux 8 / Rocky 8', 'almalinux:8'), 'el/9': ('el', 'el9', 'RHEL 9 / AlmaLinux 9 / Rocky 9', 'almalinux:9'),
    'el/10': ('el', 'el10', 'RHEL 10 / AlmaLinux 10 / Rocky 10', 'almalinux:10'),
    'fedora/43': ('fedora', 'fc43', 'Fedora 43', 'fedora:43'), 'fedora/44': ('fedora', 'fc44', 'Fedora 44', 'fedora:44'), 'fedora/45': ('fedora', 'fc45', 'Fedora 45', 'fedora:45'),
}

def fetch(path):
    c = os.path.join(CACHE, path.strip('/').replace('/', '_'))
    if not os.path.exists(c):
        with urllib.request.urlopen(REPO + path, timeout=600) as r, open(c + '.tmp', 'wb') as f: shutil.copyfileobj(r, f)
        os.rename(c + '.tmp', c)
    return c

def sh(*a, cwd=None): return subprocess.run(a, capture_output=True, cwd=cwd).stdout.decode('utf-8', 'replace')

def primary(rel):
    md = ET.parse(fetch('/%s/x86_64/repodata/repomd.xml' % rel)).getroot()
    href = [d.find('m:location', NS).get('href') for d in md.findall('m:data', NS) if d.get('type') == 'primary'][0]
    root = ET.fromstring(gzip.decompress(open(fetch('/%s/x86_64/%s' % (rel, href)), 'rb').read()))
    pk = []
    for p in root.findall('c:package', NS):
        v = p.find('c:version', NS); fmt = p.find('c:format', NS)
        ent = lambda tag: [e.get('name') for e in fmt.findall('r:%s/r:entry' % tag, NS)]
        pk.append({'name': p.find('c:name', NS).text, 'ver': v.get('ver'), 'rel': v.get('rel'),
                   'srpm': fmt.find('r:sourcerpm', NS).text, 'requires': ent('requires'), 'provides': ent('provides'),
                   'files': [f.text for f in p.findall('c:file', NS)]})
    return pk

def unpack(srpm):
    d = tempfile.mkdtemp(dir=CACHE)
    subprocess.run('rpm2cpio "%s" | cpio -idm --quiet' % srpm, shell=True, cwd=d); return d

def spec_changelog(spec):
    """our %changelog entries: the newest entries whose header carries cldn or soporte@clouding.io"""
    t = open(spec, encoding='utf-8', errors='replace').read(); cl = t.split('%changelog', 1)[1] if '%changelog' in t else ''
    out = []
    for e in re.split(r'\n(?=\* )', cl.strip()):
        if not re.search(r'cldn|soporte@clouding\.io', e.split('\n', 1)[0]): break
        out.append(e.strip())
    return '\n\n'.join(out)

def write(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True); open(path, 'w', encoding='utf-8').write(text.rstrip() + '\n')

def libtable(pkgs, provider):
    rows = []
    for p in sorted(pkgs, key=lambda p: p['name']):
        cols = ([], [], [])
        for r in sorted(set(r for r in p['requires'] if '.so' in r and not r.startswith(('rtld', 'libc.so', 'libm.so', 'libdl.so', 'libpthread.so', 'librt.so')))):
            prov = provider.get(r)
            if prov is None: cols[0].append(r)
            elif 'cldn-libs' in prov: cols[2].append('%s (`%s`)' % (r, prov))
            else: cols[1].append('%s (`%s`)' % (r, prov))
        rows.append('| `%s` | %s | %s | %s |' % (p['name'], *('<br>'.join(c) or '-' for c in cols)))
    return '\n'.join(['| binary package | from the release (base OS / EPEL) | from this repository | private copy (`phpXY-cldn-libs`) |', '|---|---|---|---|'] + rows)

summary = {}
for rel, (osd, tag, title, img) in RELS.items():
    pk = primary(rel); provider = {}
    for p in pk:
        for pr in p['provides']: provider.setdefault(pr, p['name'])
    summary[tag] = {}
    for v in VERS:
        xy = v.replace('.', ''); D = os.path.join(OUT, osd, tag, 'php' + v)
        base_srpm = sorted(set(p['srpm'] for p in pk if p['name'].startswith('php%s-' % xy) and re.match(r'php%s-php-\d' % xy, p['srpm'])))
        if not base_srpm: continue
        base_srpm = [x for x in base_srpm if 'cldn' in x] or base_srpm   # ours replaces Remi's build of the same version
        mine = [p for p in pk if p['srpm'] == base_srpm[-1]]
        coll = [p for p in pk if p['name'].startswith('php%s-' % xy) and p['srpm'].startswith('php%s-php-' % xy)]   # every binary package of the collection
        srpm = mine[0]['srpm']; ours = 'cldn' in srpm
        nvr = '%s-%s' % (mine[0]['ver'], mine[0]['rel'])
        if not ours:
            write(D + '/README.md', '\n'.join(['# PHP %s for %s' % (v, title), '', 'Published version: `php%s-php %s` (software collection `php%s`, installed under `/opt/remi/php%s`).' % (xy, nvr, xy, xy), '',
                "**Not rebuilt.** Remi Collet's own packages (rpms.remirepo.net) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same signed RPMs, only the repository metadata is ours.", '',
                '## Shared libraries', '', 'As built by Remi: the release\'s own libraries, plus the libraries Remi ships for it (also mirrored in this repository).', '',
                '## How it was tested', '', 'Like every release: in a fresh `%s` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.' % img]))
            summary[tag][v] = 'mirror ' + nvr; continue
        local = fetch('/%s/SRPMS/%s' % (rel, srpm)); d = unpack(local)
        if os.path.isdir(D + '/SOURCES'): shutil.rmtree(D + '/SOURCES')
        os.makedirs(D + '/SOURCES', exist_ok=True)
        spec = [f for f in os.listdir(d) if f.endswith('.spec')][0]
        for f in os.listdir(d):
            if f.endswith('.spec'): shutil.copy(os.path.join(d, f), D + '/' + f)
            elif not re.search(r'\.(tar\.(gz|xz|bz2)|tgz|zip)$', f): shutil.copy(os.path.join(d, f), D + '/SOURCES/' + f)
        tarballs = sorted(f for f in os.listdir(d) if re.search(r'\.(tar\.(gz|xz|bz2)|tgz|zip)$', f))
        sums = sh('sha256sum', *[os.path.join(d, f) for f in tarballs]).replace(d + '/', '').strip()
        base = BASES.get((tag, srpm))
        diffnote = 'A spec comparison requires a verified Remi source RPM for this published build.'
        added = []
        if base:
            b = unpack(os.path.join(REMI, base)); bs = [f for f in os.listdir(b) if f.endswith('.spec')][0]
            dif = sh('diff', '-u', os.path.join(b, bs), os.path.join(d, spec)).replace(os.path.join(b, bs), 'remi/' + bs).replace(os.path.join(d, spec), 'cldn/' + spec)
            write(D + '/CHANGES-vs-remi.diff', dif)
            added = sorted(f for f in os.listdir(d) if not f.endswith('.spec') and f not in os.listdir(b) and f not in tarballs)
            diffnote = 'Started from Remi Collet\'s `%s`. The complete difference in the spec file is in [`CHANGES-vs-remi.diff`](CHANGES-vs-remi.diff).' % base
            if base == 'php80-php-8.0.30-21.remi.src.rpm' and '-8.0.30-22.1.' in srpm:
                diffnote += ' The spec changelog carries a borrowed Remi 8.1.34-7 entry. The PHP 8.0 packaging base is 8.0.30-21.'
            shutil.rmtree(b)
        cl = spec_changelog(os.path.join(d, spec)); shutil.rmtree(d)
        others = sorted(set(p['srpm'] for p in pk if 'cldn' in p['srpm'] and (p['srpm'].startswith('php%s-' % xy)) and p['srpm'] != srpm
                            and (not p['srpm'].startswith('php%s-php-' % xy) or p['srpm'].startswith('php%s-php-pear-' % xy))))
        L = ['# PHP %s for %s' % (v, title), '', 'Published version: `php%s-php %s` (software collection `php%s`, installed under `/opt/remi/php%s`, as Remi\'s).' % (xy, nvr, xy, xy), '',
             '```', 'baseurl=%s/%s/x86_64/' % (REPO, rel), '```', '',
             '## Source', '', diffnote, '', 'Our source RPM: `%s` (in [`%s/%s/SRPMS/`](%s/%s/SRPMS/)). Our spec file is [`%s`](%s); every patch and extra source file is in [`SOURCES/`](SOURCES/). These are the archive checksums from the published source RPM:' % (srpm, REPO, rel, REPO, rel, spec, spec), '',
             '```', sums, '```', '']
        if others: L += ['Other source RPMs of ours for this PHP version (collection metapackage, private libraries, PEAR):', ''] + ['- `%s`' % o for o in others] + ['']
        if any('cldn' in p['srpm'] and p['srpm'] != srpm and not p['srpm'].startswith('php%s-php-pear-' % xy) for p in coll):
            L += ['The PECL extensions built for this collection are listed in [`../pecl/`](../pecl/).', '']
        L += ['## What we changed, exactly', '', 'Our `%changelog` entries. Each one names every change and the reason for it:', '', '```', cl, '```', '']
        if added: L += ['Files we added to the source RPM:', ''] + ['- [`%s`](SOURCES/%s)' % (f, f) for f in added] + ['']
        L += ['## Shared libraries', '', 'What each binary package links against, from its RPM requirements (generated by rpmbuild from the real ELF dependencies of the built files), and which package provides each library:', '',
              '- **from the release**: the operating system\'s own libraries (and EPEL where the website says EPEL is required), unchanged;',
              ('- **from this repository**: library packages this repository publishes for the release (Remi\'s, or rebuilt by us: documented in [`../deps/`](../deps/));' if any('cldn' in p['srpm'] and not re.match(r'php\d\d-', p['srpm']) for p in pk)
               else '- **from this repository**: library packages this repository publishes for the release (Remi\'s; no rebuilt dependencies of ours for this release);'),
              '- **private copy**: `phpXY-cldn-libs`, libraries installed inside the collection (`/opt/remi/phpXY/root/usr/lib64/cldn`) and found only through these packages\' RPATH; they do not replace the system libraries.', '',
              libtable(coll, provider), '',
              'A library that appears in no column is compiled into PHP itself (for example PHP\'s bundled GD or PCRE, or a symbol-isolated static SQLite where the changelog says so).', '',
              '## How to rebuild', '', 'With Docker, from the root of this repository:', '', '```sh',
              'build/rpm/rebuild-srpm.sh %s php%s     # fresh %s container: build dependencies (release + this repository), rpmbuild --rebuild of our source RPM' % (tag, v, img),
              'ls work/%s/php%s/RPMS/                   # the binary RPMs; build.exit must contain 0' % (tag, v), '```', '',
              'To fix a new issue, see [`build/README.md`](../../../build/README.md#fixing-a-new-issue).', '',
              '## How it was tested', '', '- in a fresh `%s` container: every binary package of the collection installed, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php (Apache); every extension is loaded and used;' % img,
              '- the website upgrade script for this release and version in a fresh container (nothing installed, install, second run "already up to date", version from php-repos.clouding.io, refusal on another release).']
        write(D + '/README.md', '\n'.join(L)); summary[tag][v] = 'ours ' + nvr
    # rebuilt non-PHP packages (libraries) of this release
    depsrc = sorted(set(p['srpm'] for p in pk if 'cldn' in p['srpm'] and not re.match(r'php\d\d-', p['srpm'])))
    rows = []
    for s in depsrc:
        name = re.match(r'(.+)-[^-]+-[^-]+\.src\.rpm$', s).group(1); D = os.path.join(OUT, osd, tag, 'deps', name)
        d = unpack(fetch('/%s/SRPMS/%s' % (rel, s))); spec = [f for f in os.listdir(d) if f.endswith('.spec')]
        os.makedirs(D + '/SOURCES', exist_ok=True)
        for f in os.listdir(d):
            if f.endswith('.spec'): shutil.copy(os.path.join(d, f), D + '/' + f)
            elif not re.search(r'\.(tar\.(gz|xz|bz2)|tgz|zip)$', f): shutil.copy(os.path.join(d, f), D + '/SOURCES/' + f)
        cl = spec_changelog(os.path.join(d, spec[0])) if spec else ''; shutil.rmtree(d)
        write(D + '/README.md', '\n'.join(['# %s for %s' % (s[:-8], title), '', 'Rebuilt by us for this release. Spec file and patches in this directory; our source RPM is in [`%s/%s/SRPMS/`](%s/%s/SRPMS/).' % (REPO, rel, REPO, rel), '',
            '## What we changed, exactly', '', '```', cl or '(see the spec file\'s %changelog)', '```']))
        rows.append('| [`%s`](%s/) | `%s` |' % (name, name, s))
    if rows: write(os.path.join(OUT, osd, tag, 'deps', 'README.md'), '\n'.join(['# Rebuilt dependencies for %s' % title, '', '| package | source RPM |', '|---|---|'] + rows))
    print(tag, json.dumps(summary[tag]), len(rows), 'deps', flush=True)
json.dump(summary, open(os.path.join(OUT, '.rpm-summary.json'), 'w'), indent=1)
shutil.rmtree(CACHE, ignore_errors=True)

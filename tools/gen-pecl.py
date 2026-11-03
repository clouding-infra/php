#!/usr/bin/env python3
"""Generate the PECL extension pages of this repository from what php-repos.clouding.io really publishes.

For every release we build, it reads the public indexes and writes <out>/{ubuntu,debian,el,fedora}/<release>/pecl/README.md:
every PECL extension (source package) with its version, the PHP versions it is built for, the private libraries
(php-cldn-*) it uses, and our changes (the top entry of our changelog: build-environment changes and our patches).
APT: Packages of each component, our source packages in sources/apt-pecl/<release>/ (debian/changelog).
RPM: repodata primary.xml (packages) and other.xml (changelogs) of x86_64.
usage: gen-pecl.py <repo-dir>
"""
import collections, gzip, io, os, re, subprocess, sys, tarfile, urllib.request
import xml.etree.ElementTree as ET

REPO = 'https://php-repos.clouding.io'
OUT = sys.argv[1]
VERS = ['5.6', '7.0', '7.1', '7.2', '7.3', '7.4', '8.0', '8.1', '8.2', '8.3', '8.4', '8.5']
APT = {  # codename: (os, title, built from (for copies), source packages directory)
    'trusty': ('ubuntu', 'Ubuntu 14.04 LTS (Trusty)', None), 'xenial': ('ubuntu', 'Ubuntu 16.04 LTS (Xenial)', None),
    'bionic': ('ubuntu', 'Ubuntu 18.04 LTS (Bionic)', None), 'focal': ('ubuntu', 'Ubuntu 20.04 LTS (Focal)', None),
    'resolute': ('ubuntu', 'Ubuntu 26.04 LTS (Resolute)', None), 'wheezy': ('debian', 'Debian 7 (Wheezy)', None),
    'precise': ('ubuntu', 'Ubuntu 12.04 LTS (Precise)', 'wheezy'), 'jessie': ('debian', 'Debian 8 (Jessie)', 'trusty'),
    'stretch': ('debian', 'Debian 9 (Stretch)', 'xenial'), 'buster': ('debian', 'Debian 10 (Buster)', 'bionic')}
RPM = {'el6': ('el', '6', 'EL6'), 'el7': ('el', '7', 'EL7'), 'el9': ('el', '9', 'EL9'), 'el10': ('el', '10', 'EL10'),
       'fc43': ('fedora', '43', 'Fedora 43'), 'fc44': ('fedora', '44', 'Fedora 44'), 'fc45': ('fedora', '45', 'Fedora 45')}
NOT_PECL = re.compile(r'^(php\d\.\d|php-defaults|php4-cldn|curl|pcre3|libpq|libzip|libsodium|libargon2|lmdb|libffi|openssl|libssl.*)$')

def fetch(path):
    with urllib.request.urlopen(REPO + path, timeout=300) as r: return r.read()

def stanzas(raw):
    return [dict(re.findall(r'^([A-Za-z0-9-]+): ?(.*)$', s, re.M)) for s in raw.decode('utf-8', 'replace').split('\n\n') if s.strip()]

def write(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True); open(path, 'w', encoding='utf-8').write(text.rstrip() + '\n')

def deb_changelog_top(srcdir, name, ver):
    v = ver.split(':', 1)[-1]
    for ext in ('xz', 'gz', 'bz2'):
        p = os.path.join(srcdir, '%s_%s.debian.tar.%s' % (name, v, ext))
        if os.path.exists(p):
            with tarfile.open(p) as t:
                m = t.extractfile('debian/changelog').read().decode('utf-8', 'replace')
            e = re.split(r'\n(?=\S+ \()', m)[0]
            return [l.strip()[2:] if l.strip().startswith('* ') else l.strip() for l in e.splitlines()[1:]
                    if l.strip() and not l.startswith(' --')]
    return []

def apt_release(dist):
    os_, title, src_of = APT[dist]; rel = src_of or dist
    srcdir = os.path.join(OUT, 'sources', 'apt-pecl', rel)
    ext = collections.OrderedDict()   # source -> {version, php: set, privlibs: set}
    for comp in ['php' + v for v in VERS] + ['deps']:
        try: pk = stanzas(gzip.decompress(fetch('/ubuntu/dists/%s/%s/binary-amd64/Packages.gz' % (dist, comp))))
        except Exception: continue
        for p in pk:
            src = p.get('Source', p['Package']).split(' ')[0]; ver = p['Version']
            m = re.match(r'^(\S+) \((.+)\)$', p.get('Source', '')); ver = m.group(2) if m else ver
            if 'cldn' not in ver or NOT_PECL.match(src) or src.startswith('php-cldn-'): continue
            e = ext.setdefault(src, {'versions': set(), 'php': set(), 'privlibs': set(), 'bins': 0})
            e['versions'].add(ver); e['bins'] += 1
            if comp != 'deps': e['php'].add(comp[3:])
            for d in re.findall(r'(php-cldn-[a-z0-9.+-]+?)(?:-dev)?(?: |,|$)', p.get('Depends', '')): e['privlibs'].add(d)
    rows, notes = [], []
    for src in sorted(ext):
        e = ext[src]
        if not e['php']: continue
        php = sorted(e['php'], key=lambda x: [int(i) for i in x.split('.')])
        vers = sorted(e['versions'])
        for v in vers:   # private static libraries are build dependencies only (php-cldn-<lib>-dev)
            p = os.path.join(srcdir, '%s_%s.dsc' % (src, v.split(':', 1)[-1]))
            if os.path.exists(p):
                bd = re.search(r'^Build-Depends: (.*)$', open(p, encoding='utf-8', errors='replace').read(), re.M)
                if bd: e['privlibs'].update(re.findall(r'(php-cldn-[a-z0-9.+]+(?:-[a-z0-9.+]+)*?)-dev', bd.group(1)))
        rows.append('| %s | %s | %s | %s |' % (src, '<br>'.join(v.split(':', 1)[-1] for v in vers), ', '.join(php),
                                               ', '.join(sorted(e['privlibs'])) or '-'))
        ch = [l for v in vers for l in deb_changelog_top(srcdir, src, v)]
        ch = [l for i, l in enumerate(ch) if l and l not in ch[:i]]
        if ch: notes.append('### %s\n\n' % src + '\n'.join('- ' + l for l in ch))
    head = '# PECL extensions: %s\n\n' % title
    head += ('Same packages as %s, except the extensions that do not work there (left out after testing on %s).\n\n' %
             (APT[src_of][1], title) if src_of and src_of != 'wheezy' else
             'Same packages as %s.\n\n' % APT['wheezy'][1] if src_of == 'wheezy' else
             'Built from Ondřej Surý\'s PECL source packages (sources/pecl/sury), every PHP version we publish, private '
             'copies (php-cldn-*) of the libraries this release lacks or has too old (build/pecl/privlibs).\n\n')
    head += 'Install: `apt-get install phpX.Y-<extension>` from the php-repos.clouding.io suite of this release.\n\n'
    t = '| Source package | Version | PHP versions | Private libraries |\n|---|---|---|---|\n' + '\n'.join(rows)
    write(os.path.join(OUT, os_, dist, 'pecl', 'README.md'),
          head + t + '\n\n## Our changes per source package\n\n' + ('\n\n'.join(notes) or 'None.') +
          '\n\nTests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, '
          'FastCGI, FPM and mod_php (tests/sapitest-deb.sh), in fresh containers of this release.\n')
    return len(rows)

def rpm_release(r):
    fam, n, title = RPM[r]; base = '/%s/%s/x86_64/repodata/' % (fam, n)
    rmd = fetch(base + 'repomd.xml').decode()
    loc = lambda t: re.search(r'<data type="%s">.*?<location href="([^"]+)"' % t, rmd, re.S).group(1)
    ns = {'c': 'http://linux.duke.edu/metadata/common', 'r': 'http://linux.duke.edu/metadata/rpm'}
    prim = ET.fromstring(gzip.decompress(fetch('/%s/%s/x86_64/%s' % (fam, n, loc('primary')))))
    other = ET.fromstring(gzip.decompress(fetch('/%s/%s/x86_64/%s' % (fam, n, loc('other')))))
    chl = {}
    for p in other:
        v = p.find('{http://linux.duke.edu/metadata/other}version')
        c = p.findall('{http://linux.duke.edu/metadata/other}changelog')
        if v is not None and c: chl[(p.get('name'), v.get('ver'), v.get('rel'))] = c[-1].text or ''
    ext = collections.OrderedDict()
    for p in prim.findall('c:package', ns):
        name = p.find('c:name', ns).text; v = p.find('c:version', ns); rel = v.get('rel')
        if 'cldn' not in rel or p.find('c:arch', ns).text == 'src': continue
        m = re.match(r'^php(\d)(\d)-php-(pecl-[a-z0-9_-]+|[a-z0-9_]+(?:-php)?)$', name)
        if not m or name.endswith(('-devel', '-debuginfo')): continue
        x = m.group(3)
        if not (x.startswith('pecl-') or x in ('libvirt', 'zstd', 'lz4', 'phalcon3', 'phalcon4', 'phalcon5', 'sqlsrv', 'pinba', 'ast', 'snappy', 'brotli', 'xz', 'zephir_parser', 'libvirt-php', 'grpc')): continue
        e = ext.setdefault(x, {'php': {}, 'notes': []})
        e['php']['%s.%s' % (m.group(1), m.group(2))] = '%s-%s' % (v.get('ver'), rel)
        txt = chl.get((name, v.get('ver'), rel), '')
        for l in txt.splitlines():
            l = l.strip().lstrip('- ').strip()
            if l and l not in e['notes']: e['notes'].append(l)
    rows, notes = [], []
    for x in sorted(ext):
        e = ext[x]; php = sorted(e['php'], key=lambda s: [int(i) for i in s.split('.')])
        vs = sorted(set(e['php'].values()))
        rows.append('| php-%s | %s | %s |' % (x, '<br>'.join(vs), ', '.join(php)))
        if e['notes']: notes.append('### php-%s\n\n' % x + '\n'.join('- ' + l for l in e['notes']))
    write(os.path.join(OUT, fam, r, 'pecl', 'README.md'),
          ('# PECL extensions: %s\n\n' % title) + 'Rebuilt from Remi Collet\'s PECL source RPMs (sources/rpm/remi-pecl, the version Remi '
          'builds for each PHP collection), for every PHP version we publish; private copies (php-cldn-*, and on EL6 the '
          'per-collection phpXY-remi-* libraries) of the libraries this release lacks or has too old.\n\n'
          'Install: `yum`/`dnf install phpXY-php-pecl-<extension>` from the php-repos.clouding.io repository of this release.\n\n'
          '| Package | Version-release | PHP versions |\n|---|---|---|\n' + '\n'.join(rows) +
          '\n\n## Our changes (top changelog entry of our builds)\n\n' + ('\n\n'.join(notes) or 'None.') +
          '\n\nTests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, '
          'FastCGI, FPM and the Apache module (tests/sapitest-rpm.sh), in fresh containers of this release.\n')
    return len(rows)

for d in APT: print(d, apt_release(d))
for r in RPM: print(r, rpm_release(r))

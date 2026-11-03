#!/bin/bash
# Inside almalinux:9: read the PHP version range of every Remi source RPM in /work/pecl/rpm/remi/srpms into
# /work/pecl/rpm/remi/specs.json (input of remi-pick.py). The range comes from the extension's own PECL package.xml
# (<dependencies><required><php><min>/<max>) when the tarball has one, otherwise from the spec's
# "BuildRequires: php-devel >= / <".
dnf -y -q install cpio python3 tar gzip bzip2 xz >/dev/null 2>&1
cd /work/pecl/rpm/remi; rm -rf /tmp/sp; mkdir /tmp/sp
for f in srpms/*.src.rpm; do b=$(basename $f); mkdir /tmp/sp/$b; (cd /tmp/sp/$b && rpm2cpio /work/pecl/rpm/remi/$f | cpio -i --quiet '*.spec' '*.tgz' '*.tar.gz' '*.tar.bz2' '*.tar.xz' 2>/dev/null
  for t in *.tgz *.tar.*; do [ -f "$t" ] || continue; tar xf "$t" --wildcards 'package.xml' 'package2.xml' '*/package.xml' 2>/dev/null; rm -f "$t"; done); done
python3 - <<'EOF'
import glob, json, os, re, subprocess
import xml.etree.ElementTree as ET
def vk(v): return tuple(int(x) for x in re.findall(r'\d+', v)[:2]) or (0, 0)
out = {}
for d in sorted(glob.glob('/tmp/sp/*')):
    b = os.path.basename(d); specs = glob.glob(d + '/*.spec')
    if not specs: continue
    t = open(specs[0], errors='replace').read()
    q = subprocess.run(['rpm', '-qp', '--qf', '%{NAME} %{VERSION}', '/work/pecl/rpm/remi/srpms/' + b], capture_output=True, text=True).stdout.split()
    lo = hi = None; src = 'spec'
    for px in glob.glob(d + '/package*.xml') + glob.glob(d + '/*/package*.xml'):
        try:
            r = ET.parse(px).getroot(); ns = r.tag.split('}')[0] + '}' if r.tag.startswith('{') else ''
            php = r.find(f'{ns}dependencies/{ns}required/{ns}php')
            if php is not None:
                mi = php.find(f'{ns}min'); ma = php.find(f'{ns}max')
                lo = mi.text.strip() if mi is not None and mi.text else None
                # (package.xml's <max> is inclusive, e.g. 8.4.99 or 7.4.99: the first excluded minor follows it)
                if ma is not None and ma.text:
                    a = vk(ma.text.strip()); hi = '%d.%d' % (a[0], a[1] + 1)
                src = 'package.xml'; break
        except Exception: pass
    # (the spec's own php-devel bounds also apply, e.g. libsodium2 "php-devel < 7.2": the tighter bound wins)
    for m in re.finditer(r'^BuildRequires:.*php-devel\S*\s*(>=|>|<|<=)\s*([0-9]+\.[0-9]+)', t, re.M):
        if m.group(1).startswith('>'):
            if not lo or vk(m.group(2)) > vk(lo): lo = m.group(2)
        elif not hi or vk(m.group(2)) < vk(hi): hi = m.group(2)
    out[b] = {'name': q[0] if q else b, 'version': q[1] if len(q) > 1 else '0', 'min': '%d.%d' % vk(lo) if lo else None, 'max': hi, 'from': src}
json.dump(out, open('/work/pecl/rpm/remi/specs.json', 'w'), indent=1)
print(len(out), 'srpms;', sum(1 for v in out.values() if v['from'] == 'package.xml'), 'from package.xml,', sum(1 for v in out.values() if v['min']), 'with min,', sum(1 for v in out.values() if v['max']), 'with max')
EOF

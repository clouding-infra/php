#!/bin/sh
# Prepare work/ (mounted as /work in the build container) for one EL/Fedora release and PHP version.
# usage, from the root of this repository: build/rpm/fetch-inputs.sh <release> <XY>
#   <release>  el6 | el7 | el8 | el9 | el10 | fc43 | fc44 | fc45        <XY>  56 70 71 72 73 74 80 81 82 83 84 85
# then: docker run --rm -v "$PWD/work:/work" <image> /work/build-scl.sh <XY>
# Needs: sh, python3. Every source comes from this repository (sources/rpm/):
#   remi/                Remi Collet's source RPMs the rebuilds start from (PHP, SCL metapackages, libraries, PECL/PEAR)
#   other/               other distributions' source RPMs we rebuilt (EPEL 7 argon2, EL9 pcre, Fedora 44 libzip) and
#                        the EL7 sources of EL6's build-only tools (m4, autoconf, automake, patch, cmake3)
#   almalinux8-patched/  AlmaLinux 8 library sources with their patches applied, for the private phpXY-cldn-libs
#   buildtools/          AlmaLinux 10's Autoconf 2.71 and its signing key (Fedora, PHP 5.6 only)
# The build dependencies the release lacks are our rebuilt library packages (icu69, gd-last, libzip, ...): built
# packages, downloaded from php-repos.clouding.io and checked against the repository metadata.
set -e
R=$1; XY=$2; [ -n "$R" ] && [ -n "$XY" ] || { sed -n '3,5p' "$0"; exit 2; }
ROOT=$(cd "$(dirname "$0")/../.." && pwd); W=$ROOT/work; B=$ROOT/build/rpm; S=$ROOT/sources/rpm
case $R in el6) SCRIPT=build-scl-el6.sh;; el7|el8|el9|el10) SCRIPT=build-scl-el7-el10.sh;; fc4[0-9]) SCRIPT=build-scl-fedora.sh;; *) echo "unknown release $R"; exit 2;; esac
mkdir -p "$W/srpms" "$W/el7-privlibs" "$W/fedora-buildtools" "$W/out/$R/deps/repo"
cp "$B/$SCRIPT" "$W/build-scl.sh"; cp "$B"/*.sh "$B"/*.spec "$W/"; cp -r "$B/php2shell" "$W/"; rm -f "$W/fetch-inputs.sh"
# Sury's minimal OpenSSL 3.0 patch for PHP < 7.4 on EL >= 9 / Fedora (the build script looks for it here)
for d in 5.6 7.0 7.1 7.2 7.3; do mkdir -p "$W/sury-noble/d$d/debian/patches"; cp "$B"/openssl3/php$d-*.patch "$W/sury-noble/d$d/debian/patches/"; done
cp "$S"/remi/*.src.rpm "$S"/other/*.src.rpm "$W/srpms/"; cp "$S"/almalinux8-patched/*.tar.gz "$W/el7-privlibs/"; cp "$S"/buildtools/* "$W/fedora-buildtools/"
chmod +x "$W"/*.sh
python3 - "$W" "$R" <<'PY'
import gzip, hashlib, os, re, sys, urllib.request
import xml.etree.ElementTree as ET
w, rel = sys.argv[1:]
path = {'el': 'el/%s' % rel[2:], 'fc': 'fedora/%s' % rel[2:]}[rel[:2]]
base = 'https://php-repos.clouding.io/%s/x86_64/' % path
ns = {'c': 'http://linux.duke.edu/metadata/common', 'r': 'http://linux.duke.edu/metadata/rpm', 'm': 'http://linux.duke.edu/metadata/repo'}
md = ET.fromstring(urllib.request.urlopen(base + 'repodata/repomd.xml').read())
href = [d.find('m:location', ns).get('href') for d in md.findall('m:data', ns) if d.get('type') == 'primary'][0]
pr = ET.fromstring(gzip.decompress(urllib.request.urlopen(base + href).read()))
n = 0
for p in pr.findall('c:package', ns):
    srpm = p.find('c:format/r:sourcerpm', ns).text
    if 'cldn' not in srpm or re.match(r'php\d\d-', srpm): continue
    loc = p.find('c:location', ns).get('href'); h = p.find('c:checksum', ns).text
    out = os.path.join(w, 'out', rel, 'deps', 'repo', os.path.basename(loc))
    if not os.path.exists(out): urllib.request.urlretrieve(base + loc, out)
    assert hashlib.sha256(open(out, 'rb').read()).hexdigest() == h, 'checksum mismatch: ' + loc; n += 1
print('%d rebuilt dependency RPMs' % n)
PY
echo "work/ ready for $R php$XY: docker run --rm -v \"\$PWD/work:/work\" <image of $R> /work/build-scl.sh $XY"

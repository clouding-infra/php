#!/bin/sh
# Prepare work/ (mounted as /work in the build container) for one Debian/Ubuntu release and source package.
# usage, from the root of this repository: build/debian/fetch-inputs.sh <release> <package>
#   <release>  trusty | xenial | bionic | focal | resolute | wheezy
#   <package>  php-defaults | php5.6 ... php8.5
# Needs: sh, python3, dpkg-source (dpkg-dev). Every source comes from this repository, checked against its .dsc:
#   - Sury's source package (with the upstream tarball): sources/sury/<package>/
#   - Ubuntu focal's zlib 1.2.11 / SQLite 3.31.1 (private static copies, old releases only): sources/ubuntu-focal/
# The build dependencies the release lacks are the built packages of its deps component (rebuilt libraries, php-cldn-*
# private libraries, php-common); they are downloaded from php-repos.clouding.io, checked against the signed index.
set -e
R=$1; P=$2; [ -n "$R" ] && [ -n "$P" ] || { sed -n '3,5p' "$0"; exit 2; }
ROOT=$(cd "$(dirname "$0")/../.." && pwd); W=$ROOT/work; B=$ROOT/build/debian
case $R in wheezy) OSD=debian;; trusty|xenial|bionic|focal|resolute) OSD=ubuntu;; *) echo "unknown release $R"; exit 2;; esac
REPO=https://php-repos.clouding.io/$OSD
mkdir -p "$W/src/$P" "$W/deps/$R" "$W/trusty-privlibs/out" "$W/wheezy-privlibs/out" "$W/static-src" "$W/out"
cp "$B/build-distro.sh" "$B/build-wheezy.sh" "$W/"; cp -r "$B/wheezy" "$W/"; cp "$B"/patches/*.patch "$W/trusty-privlibs/"
chmod +x "$W"/*.sh "$W"/wheezy/* 2>/dev/null || true

# 1. Sury's source package with the upstream tarball (sources/sury/), checked against the .dsc
cp "$ROOT/sources/sury/$P/"* "$W/src/$P/"
python3 - "$(ls "$W/src/$P/"*.dsc)" <<'PY'
import hashlib, os, re, sys
dsc = sys.argv[1]; d = os.path.dirname(dsc); t = open(dsc, encoding='utf-8').read()
for l in filter(None, (x.split() for x in re.search(r'^Checksums-Sha256: *\n((?: .*\n)+)', t, re.M).group(1).split('\n'))):
    h, _, f = l
    assert hashlib.sha256(open(os.path.join(d, f), 'rb').read()).hexdigest() == h, 'checksum mismatch: ' + f
    print('ok', f)
PY

# 2. the release's deps component (local APT repository for the build), checked against the signed index
python3 - "$REPO" "$R" "$W/deps/$R" <<'PY'
import gzip, hashlib, os, sys, urllib.request
repo, rel, out = sys.argv[1:]
idx = gzip.decompress(urllib.request.urlopen('%s/dists/%s/deps/binary-amd64/Packages.gz' % (repo, rel)).read()).decode()
for st in idx.split('\n\n'):
    h = dict(l.split(': ', 1) for l in st.splitlines() if ': ' in l and not l.startswith(' '))
    if not h.get('Filename') or '-dbgsym' in h.get('Package', ''): continue
    p = os.path.join(out, os.path.basename(h['Filename']))
    if not os.path.exists(p): urllib.request.urlretrieve('%s/%s' % (repo, h['Filename']), p)
    assert hashlib.sha256(open(p, 'rb').read()).hexdigest() == h['SHA256'], 'checksum mismatch: ' + p
print('deps:', len(os.listdir(out)), 'packages in', out)
PY
# (the private libraries are also looked up where the build scripts expect them)
cp "$W/deps/$R"/php-cldn-*.deb "$W/trusty-privlibs/out/" 2>/dev/null || true
cp "$W/deps/$R"/php-cldn-*.deb "$W/wheezy-privlibs/out/" 2>/dev/null || true

# 3. private static zlib / SQLite sources (used only when the release's own are too old: trusty, xenial, wheezy)
# (dpkg-source -x checks every file against the .dsc checksums)
case $R in trusty|xenial|wheezy)
  [ -d "$W/static-src/zlib-1.2.11.dfsg" ] || dpkg-source -x "$ROOT"/sources/ubuntu-focal/zlib/zlib_*.dsc "$W/static-src/zlib-1.2.11.dfsg"
  [ -d "$W/static-src/sqlite3-src" ] || dpkg-source -x "$ROOT"/sources/ubuntu-focal/sqlite3/sqlite3_*.dsc "$W/static-src/sqlite3-src";;
esac
echo "work/ ready for $R $P"

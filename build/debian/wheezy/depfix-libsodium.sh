# sourced by build-wheezy-deps.sh in the libsodium source (wheezy build-env): "dh --with autoreconf" is part of
# debhelper >= 10; on wheezy it is the separate dh-autoreconf package
sed -i -E 's/^Build-Depends: debhelper \(>= 9\)/Build-Depends: debhelper (>= 9), dh-autoreconf/' debian/control
grep -q 'dh-autoreconf' debian/control
FIXNOTE=" dh-autoreconf build dependency (debhelper < 10)."

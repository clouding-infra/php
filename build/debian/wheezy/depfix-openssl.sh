# sourced by build-wheezy-deps.sh in the openssl source (wheezy build-env): wheezy's dpkg-buildflags implements PIE by
# adding "-fPIE -pie" to every link, including the shared libcrypto/libssl (newer dpkg uses gcc specs instead), which
# then fail to link; built with hardening=+all,-pie (the libraries are PIC anyway). Only libssl1.1 is published for
# wheezy/precise (the openssl tool and libssl-dev would replace wheezy's own 1.0.1 ones).
sed -i 's/^export DEB_BUILD_MAINT_OPTIONS = hardening=+all future=+lfs$/export DEB_BUILD_MAINT_OPTIONS = hardening=+all,-pie future=+lfs/' debian/rules
grep -q 'hardening=+all,-pie' debian/rules
FIXNOTE=" hardening=+all,-pie (wheezy's dpkg-buildflags puts -pie on the shared-library links)."

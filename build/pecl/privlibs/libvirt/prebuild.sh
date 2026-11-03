# Sourced by build-privlib.sh before the build (build container only).
PRENOTE=""
# (soname majors of the libraries, for the shlibs file)
SOMAJOR=0
SOMAJOR_libvirt=0
SOMAJOR_libvirt_qemu=0
SOMAJOR_libvirt_lxc=0
SOMAJOR_libvirt_admin=0
# Ubuntu 14.04 trusty / Debian 7 wheezy: GLib 2.40 / 2.33 is too old (>= 2.48): built against the private php-cldn-glib
if [ "$C" = trusty ] || [ "$C" = wheezy ]; then export PKG_CONFIG_PATH=/usr/lib/php-cldn/glib/lib/pkgconfig DEB_LDFLAGS_APPEND="-Wl,-rpath,/usr/lib/php-cldn/glib/lib"
  PRENOTE=" Built against the private php-cldn-glib (GLib 2.50; this release's GLib is too old for libvirt 6.0)."; fi

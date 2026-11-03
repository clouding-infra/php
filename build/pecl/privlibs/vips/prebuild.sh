# Sourced by build-privlib.sh before the build (build container only).
PRENOTE=""
# (soname majors of the libraries, for the shlibs file)
SOMAJOR=42
SOMAJOR_libvips=42
SOMAJOR_libvips_cpp=42
# Debian 7 wheezy: GLib 2.33 is too old (>= 2.40): built against the private php-cldn-glib (Debian 9's GLib 2.50)
if [ "$C" = wheezy ]; then export PKG_CONFIG_PATH=/usr/lib/php-cldn/glib/lib/pkgconfig DEB_LDFLAGS_APPEND="-Wl,-rpath,/usr/lib/php-cldn/glib/lib"
  PRENOTE=" Debian 7 wheezy: built against the private php-cldn-glib (GLib 2.50; wheezy's 2.33 is too old)."; fi

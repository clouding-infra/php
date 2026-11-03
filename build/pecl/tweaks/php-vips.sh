# php-vips: where libvips is built against the private php-cldn-glib (Debian 7 wheezy), the extension links GLib
# directly too: it is built against that GLib as well and finds it through its RPATH
if cldn_has_privlib glib; then export PKG_CONFIG_PATH="/usr/lib/php-cldn/glib/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}" DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-Wl,-rpath,/usr/lib/php-cldn/glib/lib"
  TWEAKNOTE="$TWEAKNOTE Build-env: GLib from the private php-cldn-glib (as libvips), through the extension's RPATH."; fi

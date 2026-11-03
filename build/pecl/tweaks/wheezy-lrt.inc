# (included by the php-mongodb* / xdebug* tweaks) Debian 7 wheezy's glibc 2.13 has clock_gettime in librt only (moved to
# libc in 2.17): the module is linked with librt there, or it fails to load ("undefined symbol: clock_gettime")
if [ "$C" = wheezy ]; then export DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-Wl,--no-as-needed,-lrt,--as-needed"
  TWEAKNOTE="$TWEAKNOTE Build-env: linked with librt (glibc 2.13 has clock_gettime there)."; fi

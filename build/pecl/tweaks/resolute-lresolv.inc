# (included by the php-mongodb-1-9 / 1-11 tweaks) Ubuntu 26.04 resolute, glibc >= 2.34: res_search moved into libc, so
# these versions' configure no longer links libresolv, but the ns_* functions they also use (ns_parserr, ns_initparse)
# stayed in libresolv: the module is linked with libresolv there, or it fails to load ("undefined symbol: ns_parserr");
# later mongodb versions check for the ns_* functions themselves
if [ "$C" = resolute ]; then export DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-Wl,--no-as-needed,-lresolv,--as-needed"
  TWEAKNOTE="$TWEAKNOTE Build-env: linked with libresolv (glibc >= 2.34 keeps the ns_* functions there)."; fi

# (included by the tweaks of sources that build-depend on libtool-bin) Debian 7 wheezy and Ubuntu 14.04 trusty have no
# libtool-bin package: the libtool program is still in their libtool package (split out only in later releases)
if [ "$C" = wheezy ] || [ "$C" = trusty ]; then
  for f in debian/control debian/control.in; do [ -f $f ] && sed -i -E 's/\blibtool-bin\b/libtool/' $f; done
  ! grep -q 'libtool-bin' debian/control
  TWEAKNOTE="$TWEAKNOTE Build-env: build-depends on libtool instead of libtool-bin (no libtool-bin in this release; the libtool program is in its libtool package)."
fi

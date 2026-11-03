# php-pecl-gearman: where this release uses our private php-cldn-gearman (EL10 / Fedora: no libgearman, see
# privlibs-hook.inc), config.m4 (which searches only the default paths) is pointed at it
if ls /cldnlocal/php-cldn-gearman-devel-[0-9]*.rpm >/dev/null 2>&1; then
  sed -i -E 's#--with-php-config=#--with-gearman=/usr/lib64/php-cldn/gearman --with-php-config=#' $S; grep -n 'php-cldn/gearman' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: configured with --with-gearman=/usr/lib64/php-cldn/gearman (private php-cldn-gearman)"
  # (where it is linked statically (its lib/static/): libgearman is C++ and uses libuuid, so the extension also links
  # the C++ runtime and libuuid, which config.m4's -lgearman does not bring)
  if rpm -qpl $(ls /cldnlocal/php-cldn-gearman-devel-[0-9]*.rpm | head -1) 2>/dev/null | grep -q '/lib/static/libgearman.a$'; then
    sed -i -E '0,/^BuildRequires:/s//BuildRequires:  libuuid-devel\n&/' $S; grep -n 'libuuid-devel' $S | head -1
    export LDFLAGS="${LDFLAGS:+$LDFLAGS }-Wl,--no-as-needed -lstdc++ -luuid -Wl,--as-needed"; CLDN_NOTE="$CLDN_NOTE
- build-env: linked with the C++ runtime (-lstdc++) and libuuid (-luuid), for the static private libgearman"; fi; fi

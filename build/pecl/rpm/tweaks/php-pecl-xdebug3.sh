# php-pecl-xdebug3: its compression needs zlib >= 1.2.9 (BuildRequires pkgconfig(zlib) >= 1.2.9); EL6 / EL7 have older
# ones. Where our PHP collection build ships its own zlib (php<XY>-cldn-libs: static zlib with its zlib.pc, under
# /opt/remi/php<XY>/root/usr, the one PHP itself is built with there), the extension is built against that same zlib
if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then
  if ls /cldnlocal/php$V-cldn-libs-devel-[0-9]*.rpm >/dev/null 2>&1 && rpm2cpio $(ls /cldnlocal/php$V-cldn-libs-devel-[0-9]*.rpm | head -1) 2>/dev/null | cpio -t 2>/dev/null | grep -q 'pkgconfig/zlib.pc$'; then
    R=/opt/remi/php$V/root/usr
    sed -i -E "s/^BuildRequires:([[:space:]]+)pkgconfig\(zlib\).*/BuildRequires:\1php$V-cldn-libs-devel/" $S; grep -n "php$V-cldn-libs-devel" $S | head -1
    export PKG_CONFIG_PATH="$R/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
    CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: compression built with the zlib of our php$V collection build (php$V-cldn-libs, static, $R; EL$EL's zlib is older than 1.2.9)"; fi; fi

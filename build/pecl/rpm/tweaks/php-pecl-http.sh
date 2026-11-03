# php-pecl-http (4.x): needs libcurl >= 7.61.1; EL6 / EL7 have older ones. Where our PHP collection build ships its own
# libcurl (php<XY>-cldn-libs, the libcurl PHP's own curl extension of that collection uses, under /opt/remi/php<XY>/root/usr,
# RPATH), the extension is built against that same libcurl, with the same RPATH. That libcurl has no curl-config, which
# configure reads (<libcurl dir>/bin/curl-config): in this throwaway build container only, a curl-config answering from
# its libcurl.pc (user decision 2026-11-02, 4a); it is not part of any package
if ls /cldnlocal/php$V-cldn-libs-devel-[0-9]*.rpm >/dev/null 2>&1 && rpm2cpio $(ls /cldnlocal/php$V-cldn-libs-devel-[0-9]*.rpm | head -1) 2>/dev/null | cpio -t 2>/dev/null | grep -q 'pkgconfig/libcurl.pc$'; then
  R=/opt/remi/php$V/root/usr
  sed -i -E "0,/^BuildRequires:/s//BuildRequires:  php$V-cldn-libs-devel\n&/" $S
  sed -i "s#--with-http-libcurl-dir=%{_root_prefix}#--with-http-libcurl-dir=$R#" $S; grep -nE 'cldn-libs-devel|libcurl-dir' $S | head -3
  mkdir -p $R/bin; cat > $R/bin/curl-config <<CC
#!/bin/sh
# (php-repos.clouding.io build container only: curl-config of php$V-cldn-libs's libcurl, from its libcurl.pc)
export PKG_CONFIG_PATH=$R/lib64/pkgconfig
case "\$1" in
  --version) echo "libcurl \$(pkg-config --modversion libcurl)";;
  --cflags) pkg-config --cflags libcurl;;
  --libs) pkg-config --libs libcurl;;
  --prefix) echo $R;;
  *) exit 1;;
esac
CC
  chmod 755 $R/bin/curl-config
  export PKG_CONFIG_PATH="$R/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}" LDFLAGS="${LDFLAGS:+$LDFLAGS }-Wl,-rpath,$R/lib64"
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: built against the libcurl of our php$V collection build (php$V-cldn-libs, $R, RPATH), as PHP's own curl extension there (its curl-config made from its libcurl.pc, build only)"; fi

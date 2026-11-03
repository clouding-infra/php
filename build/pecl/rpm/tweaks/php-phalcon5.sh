# php-phalcon5 on EL6/EL7: their make (3.81 / 3.82) does not finish "make install" on phalcon's generated 1.1 MB
# Makefile (runs for hours at full CPU): build container only, the GNU make of the devtoolset already used for the
# compiler (devtoolset-9 on EL6, devtoolset-11 on EL7) is used as /usr/bin/make
if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then DTS=11; [ "$EL" = 6 ] && DTS=9
  yum -y -q install devtoolset-$DTS-make && ln -sf /opt/rh/devtoolset-$DTS/root/usr/bin/make /usr/bin/make && make --version | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: GNU make of devtoolset-$DTS as make (the system make does not finish on phalcon's generated Makefile)"; fi

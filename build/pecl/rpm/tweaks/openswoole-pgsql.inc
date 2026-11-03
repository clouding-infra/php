# (included by the php-pecl-openswoole* tweaks) EL6/EL7: config.m4's --with-postgres without a directory looks in /usr
# (EL6: PostgreSQL 8.4, too old); where the collection has its private libraries (phpXY-cldn-libs, with libpq), it is
# pointed at them, as the collection's PHP pgsql extension. config.m4 looks for <dir>/include and <dir>/lib/libpq.so,
# and the collection keeps its libraries in lib64: <dir> is a link tree in this build container only (include ->
# the collection's include, lib -> its lib64); the module's RPATH is the collection's lib64 (el67-libs.inc)
if { [ "$EL" = 6 ] || [ "$EL" = 7 ]; } && ls /cldnlocal/php$V-cldn-libs-devel-*.rpm >/dev/null 2>&1; then
  Q=/tmp/cldn-pq; mkdir -p $Q; ln -sfn /opt/remi/php$V/root/usr/include $Q/include; ln -sfn /opt/remi/php$V/root/usr/lib64 $Q/lib
  sed -i -E "s#--with-postgres( |\\|$)#--with-postgres=$Q\1#" $S; grep -n -- '--with-postgres' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: PostgreSQL client from php$V-cldn-libs (--with-postgres, through a link tree to its include and lib64)"; fi

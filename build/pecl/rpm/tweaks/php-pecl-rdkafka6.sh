# php-pecl-rdkafka6 / rdkafka7 (EL >= 8, Fedora): Remi's spec builds by default against Remi's own librdkafka >= 2.2 under
# /opt (%bcond move_to_opt), which is not in our repository and is newer than these releases' librdkafka (EL9 1.6.1,
# EL10 2.1.1). The spec's own other branch (move_to_opt off) builds against the distribution's librdkafka-devel >= 1.4:
# that one is used (default changed to off)
if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 8 ]; }; then
  sed -i -E 's/^%bcond_without([[:space:]]+)move_to_opt$/%bcond_with\1move_to_opt/' $S; grep -n 'move_to_opt$' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: built with the spec's move_to_opt option off: against the distribution's librdkafka (not Remi's own /opt librdkafka >= 2.2)"; fi
# (EL6: built against this collection's own copy of Remi's librdkafka (php<XY>-remi-librdkafka, el67-libs.inc). The
# spec's run-time "Requires: ... >= %{buildver}" takes the version from pkg-config at build time, which fails there
# (that rdkafka.pc requires the collection's OpenSSL .pc), so it became ">= 65536": the package requires that
# library without the version floor; it is published with the very build it was linked against)
if [ "$EL" = 6 ]; then
  sed -i -E 's/^(Requires:[[:space:]]+%\{\?vendeur:%\{vendeur\}-\}librdkafka%\{\?_isa\})[[:space:]]*>=[[:space:]]*%\{buildver\}/\1/' $S; grep -nE '^Requires:.*librdkafka' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: run-time requirement on this collection's librdkafka without the build-time version floor (pkg-config cannot read it there)"; fi

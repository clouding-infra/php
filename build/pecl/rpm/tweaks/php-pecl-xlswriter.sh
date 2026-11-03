# php-pecl-xlswriter, EL6: the bundled minizip uses zlib's z_off64_t, which zlib 1.2.3 (EL6) does not have (zlib >= 1.2.4):
# compiled with z_off64_t defined as off64_t, the type it stands for
if [ "$EL" = 6 ]; then CLDN_OPTX="${CLDN_OPTX:+$CLDN_OPTX }-Dz_off64_t=off64_t"; CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: C compiled with -Dz_off64_t=off64_t (zlib 1.2.3 has no z_off64_t; bundled minizip)"; fi

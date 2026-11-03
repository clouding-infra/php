# remi-librdkafka on EL6: RapidJSON (used only by the test suite, which is not run) and python3 (not needed to build the
# library: librdkafka's configure is a shell script) are not available there
if [ "$EL" = 6 ]; then sed -i -E '/^BuildRequires:.*pkgconfig\(RapidJSON\)/d; /^BuildRequires: *python3 *$/d' $S
  # (configure takes our collection's static zlib (php<XY>-cldn-libs) for its self-contained librdkafka-static.a and
  # writes it as "-Wl,--exclude-libs,libz.a" into MKL_STATIC_LIBS, which ar cannot add: that optional archive, which
  # nothing uses (the extensions link the shared library), is made from librdkafka.a alone)
  sed -i '0,/^make %{?_smp_mflags}$/s//sed -i -E "s|^(MKL_STATIC_LIBS[[:space:]]*=).*|\\1|" Makefile.config\n&/' $S; grep -n 'MKL_STATIC_LIBS' $S | head -1
  N2="$N2
- EL6 build-env: without the RapidJSON (tests only) and python3 build dependencies; librdkafka-static.a made without the static zlib"; fi

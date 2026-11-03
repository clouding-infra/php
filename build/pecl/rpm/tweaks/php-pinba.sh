# php-pinba, Fedora >= 45: protobuf-c 1.5.2 is packaged as protobuf3-c there (it obsoletes protobuf-c, while the old
# protobuf-c-devel still requires protobuf-c: not installable): the build dependency is protobuf3-c-devel (same library
# and version, pkgconfig(libprotobuf-c))
if [ -n "$FED" ] && [ "$FED" -ge 45 ] && grep -qE '^BuildRequires:.*protobuf-c-devel' $S; then
  sed -i -E '/^BuildRequires:/s/protobuf-c-devel/protobuf3-c-devel/' $S; grep -n 'protobuf3-c-devel' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- Fedora $FED build-env: built with protobuf3-c-devel (protobuf-c 1.5.2 under its Fedora $FED name)"; fi

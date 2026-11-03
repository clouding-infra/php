#!/bin/sh
# (php-repos.clouding.io) static form of this private library (user decision 2026-10-31, see ../STATIC): the -dev package
# keeps the static library (position-independent code) and has no lib*.so link, so that the extensions link it
# statically (their link hides its symbols); the private fields of its .pc files (Libs.private, Requires.private) go
# into Libs / Requires, as a static link needs them. usage: cldn-static.sh <installed prefix, debian/tmp/...>
set -e; D=$1
find "$D/lib" -maxdepth 1 -name 'lib*.so' -type l -delete; rm -f "$D"/lib/*.la; ls "$D"/lib/*.a
for pc in "$D"/lib/pkgconfig/*.pc; do [ -f "$pc" ] || continue
  perl -0pi -e 'my %p; while (s/^(Libs|Requires)\.private:[ \t]*([^\n]*)\n//m) { $p{$1} = $2 }
    for my $k (keys %p) { next unless length $p{$k}; s/^$k:([^\n]*)/$k:$1 $p{$k}/m or $_ .= "$k: $p{$k}\n" }' "$pc"
  grep -E '^(Libs|Requires)' "$pc" || true; done


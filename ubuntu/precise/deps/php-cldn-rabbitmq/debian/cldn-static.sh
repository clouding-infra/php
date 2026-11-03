#!/bin/sh
# (php-repos.clouding.io) static form of this private library (user decision 2026-10-31, see ../STATIC): its static
# library (position-independent code) goes into lib/static/ of the -dev package, the only directory the PHP extensions
# link it from (statically, their link hides its symbols); lib/ keeps the shared library and its .so link, for the other
# private libraries built on it. The private fields of its .pc files (Libs.private, Requires.private) go into Libs /
# Requires, as a static link needs them. usage: cldn-static.sh <installed prefix, debian/tmp/...>
set -e; D=$1
rm -f "$D"/lib/*.la; mkdir -p "$D/lib/static"; mv "$D"/lib/*.a "$D/lib/static/"; ls "$D/lib/static"
for pc in "$D"/lib/pkgconfig/*.pc; do [ -f "$pc" ] || continue
  perl -0pi -e 'my %p; while (s/^(Libs|Requires)\.private:[ \t]*([^\n]*)\n//m) { $p{$1} = $2 }
    for my $k (keys %p) { next unless length $p{$k}; s/^$k:([^\n]*)/$k:$1 $p{$k}/m or $_ .= "$k: $p{$k}\n" }' "$pc"
  grep -E '^(Libs|Requires)' "$pc" || true; done

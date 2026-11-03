# (sourced by build-pecl-rpm.sh (on EL6/EL7 through el67-libs.inc), in the build container, with the spec in $S, the
# collection in $V; it adds to $PCX, which the caller exports to PKG_CONFIG_PATH)
# (our private libraries php-cldn-<lib> (rpm/gen-privlib-rpm.sh), where this release lacks a library or has it too
# old: pecl/privlibs/<lib>/rpm-stands-for lists the -devel / pkgconfig() names it stands for; the extension is built
# against it, under /usr/lib64/php-cldn/<lib>, with its RPATH)
# (a library built once per collection (EL6, with OpenSSL: rpm/privlib-coll.py) is php-cldn-<lib>-phpXY: this collection's)
for sf in /work/pecl/privlibs/*/rpm-stands-for; do l=$(basename $(dirname $sf))
  if ls /cldnlocal/php-cldn-$l-php$V-devel-[0-9]*.rpm >/dev/null 2>&1; then l=$l-php$V; else ls /cldnlocal/php-cldn-$l-devel-[0-9]*.rpm >/dev/null 2>&1 || continue; fi
  used=""; for dp in $(cat $sf); do e=$(echo "$dp" | sed 's/[.+()]/\\&/g'); grep -qE "^BuildRequires:.*(^|[ ,])$e( |,|$)" $S || continue
    sed -i -E "/^BuildRequires:/s/(^|[ ,])$e( *[<>=]+ *[0-9:.]+)?/\1php-cldn-$l-devel/g" $S; used="$used $dp"
    # (and the spec's own run-time requirement on that system library, e.g. "Requires: librabbitmq%{?_isa} >= 0.11")
    case $dp in *-devel) b=$(echo "${dp%-devel}" | sed 's/[.+]/\\&/g'); grep -nE "^Requires:[[:space:]]+$b(%\{\?_isa\})?([[:space:]]*[<>=].*)?[[:space:]]*$" $S || true
      sed -i -E "/^Requires:[[:space:]]+$b(%\{\?_isa\})?([[:space:]]*[<>=].*)?[[:space:]]*$/d" $S;; esac; done
  [ -n "$used" ] || continue; P=/usr/lib64/php-cldn/$l; PCX="$P/lib/pkgconfig${PCX:+:$PCX}"
  # (whichever name matched, e.g. pkgconfig(libsodium): the spec's Requires on any system package it stands for)
  for dp in $(grep -- '-devel$' $sf); do b=$(echo "${dp%-devel}" | sed 's/[.+]/\\&/g')
    sed -i -E "/^Requires:[[:space:]]+$b(%\{\?_isa\})?([[:space:]]*[<>=].*)?[[:space:]]*$/d" $S; done
  # (the private libraries its headers use in turn (its -devel requires php-cldn-<dep>-devel, e.g. gpgme -> gpg-error, assuan))
  for dl in $(rpm -qp --requires $(ls /cldnlocal/php-cldn-$l-devel-[0-9]*.rpm | head -1) 2>/dev/null | sed -n -E 's/^php-cldn-(.*)-devel.*/\1/p'); do
    export CPPFLAGS="${CPPFLAGS:+$CPPFLAGS }-I/usr/lib64/php-cldn/$dl/include"; PCX="/usr/lib64/php-cldn/$dl/lib/pkgconfig:$PCX"; done
  # (a library marked STATIC (pecl/privlibs/<lib>/STATIC, user decision 2026-10-31) has its static library in
  # lib/static/ of its -devel package (only .a files there): linked from there into the extension with its symbols
  # hidden, so that no other copy of it in the same process (a system library loaded by httpd or by another extension)
  # can take its place; no RPATH, no run-time Requires)
  # (privlibs/<lib>/NOSTATIC-<os>: not on that release, where its static archives cannot be linked into an extension)
  if [ -f /work/pecl/privlibs/$(basename $(dirname $sf))/STATIC ] && [ ! -f /work/pecl/privlibs/$(basename $(dirname $sf))/NOSTATIC-$OS ]; then
    export CPPFLAGS="${CPPFLAGS:+$CPPFLAGS }-I$P/include" LDFLAGS="${LDFLAGS:+$LDFLAGS }-L$P/lib/static" CLDN_PRIVLIBS="$CLDN_PRIVLIBS $l"
    case " $LDFLAGS " in *" -Wl,--exclude-libs,ALL "*) ;; *) export LDFLAGS="$LDFLAGS -Wl,--exclude-libs,ALL";; esac
    CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: built against the private php-cldn-$l (instead of$used), linked statically with its symbols hidden"; continue; fi
  export CPPFLAGS="${CPPFLAGS:+$CPPFLAGS }-I$P/include" LDFLAGS="${LDFLAGS:+$LDFLAGS }-L$P/lib -Wl,-rpath,$P/lib" CLDN_PRIVLIBS="$CLDN_PRIVLIBS $l"
  # (its sonames are not advertised: explicit Requires on php-cldn-<lib>, automatic soname requirements dropped)
  SON=$(rpm -qpl $(ls /cldnlocal/php-cldn-$l-[0-9]*.x86_64.rpm | head -1) | sed -n -E 's#.*/(lib[^/]*\.so\.[0-9]+)$#\1#p' | sort -u)
  ${PY:-python} /work/pecl/rpm/privlib-requires.py $S $l $SON; grep -n -A1 "php-cldn-$l%" $S | head -3
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: built against the private php-cldn-$l (instead of$used; under $P, through the RPATH)"; done

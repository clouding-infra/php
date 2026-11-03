#!/bin/bash
# Stage the PECL publication (single publish of the PECL extensions, 2026-11-01): /root/publish-pecl/apt/<codename>/
# <component>/ and /root/publish-pecl/rpm/<release>/{rpms,srpms}, from the tested build outputs (build.exit 0 only).
# APT: phpX.Y-<ext> binaries into component phpX.Y; version-neutral php-<ext> packages, the private libraries
# (php-cldn-*) and the source packages into deps (as for the PHP builds; Debian counterparts are made at import).
# RPM: the extension packages and private libraries of each release, and the Fedora 45 PHP 7.4 / 8.0 / 8.1 rebuilds
# with the ext/xml libxml2 >= 2.13.2 backport (cldn2). Not staged: debug symbols, build-only packages, Sury's original
# source packages, unpublished diagnostic builds (directories starting with "_").
set -e
B=/root/php-repos-build; P=$B/pecl/out; S=/root/publish-pecl; rm -rf $S; mkdir -p $S
skip() { echo "SKIP $1 (build.exit $(cat $1/build.exit 2>/dev/null || echo none))" >> $S/skipped.txt; }
put() { mkdir -p $2; ln -f "$1" $2/ 2>/dev/null || cp "$1" $2/; }
# --- APT
for c in trusty xenial bionic focal resolute wheezy; do
  for d in $P/$c/*/; do d=${d%/}; n=$(basename $d); case $n in _*|tools) continue;; esac
    if [ "$n" = privlibs ]; then
      for f in $d/php-cldn-*; do [ -f "$f" ] || continue; case $f in *-dbgsym_*|*.changes|*.buildinfo|*.exit|*.log) continue;; esac; put "$f" $S/apt/$c/deps; done; continue; fi
    [ "$(cat $d/build.exit 2>/dev/null)" = 0 ] && [ -d $d/packages ] || { skip $d; continue; }
    for f in $d/packages/*; do b=$(basename $f)
      case $b in *-dbgsym_*|*-build-deps_*|*.changes|*.buildinfo|SHA256SUMS|*+deb.sury.org+1.dsc|*+deb.sury.org+1.debian.tar.*) continue;; esac
      case $b in
        php[0-9].[0-9]-*.deb) v=${b%%-*}; put "$f" $S/apt/$c/$v;;
        *.deb) put "$f" $S/apt/$c/deps;;
        *.dsc) case $b in *cldn*) put "$f" $S/apt/$c/deps;; esac;;
        *) put "$f" $S/apt/$c/deps;;
      esac; done; done; done
# (Debian counterparts, user decision 2026-11-02 (1a): jessie / stretch / buster get the trusty / xenial / bionic
# packages except every file of the sources that failed there (pecl/out/counterpart-exclude-src-<suite>.txt, from the
# counterpart tests); precise gets all of wheezy's (tested), at import as before)
for p in "jessie trusty" "stretch xenial" "buster bionic"; do set -- $p; t=$1 s=$2; X=$P/counterpart-exclude-src-$t.txt
  [ -f $X ] || { echo "MISSING $X"; exit 1; }; : > $S/excluded-$t.txt
  for n in $(cat $X); do for f in $P/$s/$n/packages/*; do echo $(basename $f) >> $S/excluded-$t.txt; done; done
  for cd in $S/apt/$s/*/; do comp=$(basename $cd); for f in $cd*; do b=$(basename $f)
      grep -qxF "$b" $S/excluded-$t.txt || put "$f" $S/apt/$t/$comp; done; done
  echo "counterpart $t (from $s): $(wc -l < $S/excluded-$t.txt) files of $(wc -l < $X) sources excluded" >> $S/counterparts.txt; done
# (several source variants of one extension, e.g. php-decimal 1.5.0 and 1.5.3, can build the same binary package for a
# PHP version, and their version-neutral php-<ext> packages always: a repository has one version per package, so the
# newest .deb of each binary package and the newest .dsc (with its files) of each source are staged, the others are
# listed in superseded.txt; then the check that one file per binary package is left)
: > $S/superseded.txt
for cd in $S/apt/*/*/; do
  for n in $(ls $cd | sed -n 's/^\([^_]*\)_[^_]*_[a-z0-9]*\.deb$/\1/p' | sort | uniq -d); do
    best=""; for f in $cd${n}_*.deb; do v=$(basename $f | cut -d_ -f2); [ -z "$best" ] || dpkg --compare-versions "$v" gt "$best" && best=$v; done
    for f in $cd${n}_*.deb; do [ "$(basename $f | cut -d_ -f2)" = "$best" ] || { echo "${f#$S/}" >> $S/superseded.txt; rm -f $f; }; done; done
  for n in $(ls $cd | sed -n 's/^\([^_]*\)_[^_]*\.dsc$/\1/p' | sort | uniq -d); do
    best=""; for f in $cd${n}_*.dsc; do v=$(basename $f .dsc | cut -d_ -f2); [ -z "$best" ] || dpkg --compare-versions "$v" gt "$best" && best=$v; done
    for f in $cd${n}_*.dsc; do v=$(basename $f .dsc | cut -d_ -f2); [ "$v" = "$best" ] && continue
      echo "${f#$S/}" >> $S/superseded.txt; rm -f $f $cd${n}_$v.debian.tar.* $cd${n}_$v.diff.gz; done; done; done
for cd in $S/apt/*/*/; do ls $cd | sed -n 's/^\([^_]*\)_[^_]*_[a-z0-9]*\.deb$/\1/p' | sort | uniq -d | sed "s#^#DUP $cd: #"; done > $S/duplicates.txt
# --- RPM
for r in el6 el7 el9 el10 fc43 fc44 fc45; do
  # (not php-pear: our PECL builds rebuild it only as a build dependency; the published php-pear is the one of our PHP
  # builds (rpm/out/<os>/phpXY-pecl), which must not be replaced by it - 2026-11-03 el9/el10 php56 cldn2 -> cldn1, restored)
  for d in $P/$r/php[0-9][0-9]/*/; do d=${d%/}; case $(basename $d) in php-pear) continue;; esac
    [ "$(cat $d/build.exit 2>/dev/null)" = 0 ] || { skip $d; continue; }
    for f in $d/*.rpm; do b=$(basename $f); case $b in *cldn*) ;; *) continue;; esac
      case $b in *-debuginfo-*|*-debugsource-*) continue;; *.src.rpm) put "$f" $S/rpm/$r/srpms;; *) put "$f" $S/rpm/$r/rpms;; esac; done; done
  # (all private libraries: php-cldn-* and, EL6, the per-collection copies of Remi's libraries, phpXY-remi-*, which
  # extensions of those collections need at run time)
  for f in $P/$r/privlibs/*.rpm; do [ -f "$f" ] || continue; b=$(basename $f)
    case $b in *-debuginfo-*|*-debugsource-*) continue;; *.src.rpm) put "$f" $S/rpm/$r/srpms;; *) put "$f" $S/rpm/$r/rpms;; esac; done
done
# (Fedora 45: PHP 7.4 / 8.0 / 8.1 rebuilt with the ext/xml backport, cldn2)
for v in 74 80 81; do d=$B/rpm/out/fc45/php$v; [ "$(cat $d/build.exit)" = 0 ] || { skip $d; continue; }
  for f in $d/*cldn2*.rpm; do b=$(basename $f); case $b in *-debuginfo-*|*-debugsource-*) continue;; *.src.rpm) put "$f" $S/rpm/fc45/srpms;; *) put "$f" $S/rpm/fc45/rpms;; esac; done; done
# --- summary
for c in $(ls $S/apt 2>/dev/null); do for comp in $(ls $S/apt/$c); do printf 'apt %-9s %-7s %5s debs %4s dsc\n' $c $comp $(ls $S/apt/$c/$comp | grep -c '\.deb$') $(ls $S/apt/$c/$comp | grep -c '\.dsc$'); done; done
for r in $(ls $S/rpm); do printf 'rpm %-5s %5s rpms %4s srpms\n' $r $(ls $S/rpm/$r/rpms 2>/dev/null | wc -l) $(ls $S/rpm/$r/srpms 2>/dev/null | wc -l); done
echo "skipped (not built OK): $(cat $S/skipped.txt 2>/dev/null | wc -l)"; cat $S/counterparts.txt; echo "duplicates: $(wc -l < $S/duplicates.txt)"; head -20 $S/duplicates.txt; du -sh $S

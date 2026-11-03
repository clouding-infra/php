#!/bin/bash
# PECL publish 2026-11-03, EL/Fedora part, on php-repos.clouding.io: publish the staged RPMs
# (/srv/publish-pecl/rpm/<el6 el7 el9 el10 fc43 fc44 fc45>/{rpms,srpms}) with php-repos-publish-el / -fedora (replace
# only same NAME.ARCH builds of ours, sign exactly the copied files, regenerate and sign the metadata, availability,
# Cloudflare purge of /el/<rel>/ or /fedora/<rel>/). Files already published with the same name are not copied again.
set -e
S=/srv/publish-pecl/rpm
for r in el6 el7 el9 el10 fc43 fc44 fc45; do [ -d $S/$r ] || continue
  n=${r#el}; n=${n#fc}; case $r in el*) base=/srv/php-repos/el/$n; pub=php-repos-publish-el;; fc*) base=/srv/php-repos/fedora/$n; pub=php-repos-publish-fedora;; esac
  mkdir -p $S/$r/rpms $S/$r/srpms
  skip=0; for t in rpms:x86_64/cldn srpms:SRPMS; do d=$S/$r/${t%%:*}; dst=$base/${t#*:}
    for f in $d/*.rpm; do [ -e "$f" ] || continue; [ -e "$dst/$(basename $f)" ] && { rm -f "$f"; skip=$((skip+1)); }; done; done
  echo "== $r: $(ls $S/$r/rpms | wc -l) rpms, $(ls $S/$r/srpms | wc -l) srpms to publish ($skip already published unchanged)"
  /usr/local/sbin/$pub $n $S/$r 2>&1 | tail -6
done

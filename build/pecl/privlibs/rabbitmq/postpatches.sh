# Sourced by build-privlib.sh after the distribution's patches are copied into debian/patches (cwd: /b, the source
# tree is $N-$UPV). Debian 12's librabbitmq 0.11.0-1+deb12u3 CVE patches carry tool attribution lines in their git
# headers: the author line is set to the patch origin (rabbitmq-c upstream, via Debian), the attribution trailers are
# removed. Only header lines change: every diff is applied exactly as Debian ships it.
for p in $N-$UPV/debian/patches/CVE-*.patch; do
  [ -f "$p" ] || continue
  sed -i -E -e 's/^From: [^<]*<noreply@[a-z.]+>$/From: rabbitmq-c upstream (via Debian 12 librabbitmq 0.11.0-1+deb12u3)/' \
             -e '/^Co-Authored-By: /d' -e '/^[A-Za-z]+-Session: https:/d' "$p"
done
if grep -l 'noreply@\|^Co-Authored-By: \|-Session: https:' $N-$UPV/debian/patches/*.patch; then echo "attribution lines left"; exit 1; fi
PRENOTE="$PRENOTE Rebuild cldn2: in the git headers of Debian's CVE patches, the author line set to the patch origin (rabbitmq-c upstream) and the attribution trailers removed; every diff, and so the built library, unchanged."

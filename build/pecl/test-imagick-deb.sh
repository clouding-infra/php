#!/bin/bash
# Fresh container of the release: install phpX.Y-cli + phpX.Y-imagick (with the private ImageMagick) from the local
# build output for every PHP version built, and exercise imagick. usage: test-imagick-deb.sh <release dir name>
C=$1; export DEBIAN_FRONTEND=noninteractive LANG=C
grep -q precise /etc/lsb-release 2>/dev/null && sed -i -E 's#http://(archive|security).ubuntu.com/ubuntu#http://old-releases.ubuntu.com/ubuntu#' /etc/apt/sources.list
apt-get update -q >/dev/null 2>&1; apt-get -y -q install --no-install-recommends dpkg-dev >/dev/null 2>&1
mkdir -p /r; for d in /work/deps/$C /work/out/$C/php*/packages /work/$C-privlibs/out /work/pecl/out/$C/privlibs /work/pecl/out/$C/php-imagick/packages; do cp $d/*.deb /r/ 2>/dev/null; done
rm -f /r/*-dbgsym_* /r/*-build-deps_*; (cd /r && dpkg-scanpackages -m . /dev/null > Packages 2>/dev/null); echo "deb [trusted=yes] file:/r ./" > /etc/apt/sources.list.d/r.list
printf 'Package: *\nPin: origin ""\nPin-Priority: 900\n' > /etc/apt/preferences.d/local-first; apt-get update -q >/dev/null 2>&1
cat > /t.php <<'PHP'
<?php
$im = new Imagick(); $im->newImage(120, 80, new ImagickPixel('#3366cc')); $d = new ImagickDraw(); $d->setFillColor('white'); $d->rectangle(10, 10, 60, 40); $im->drawImage($d);
$ok = [];
foreach (['PNG', 'JPEG', 'GIF', 'WEBP', 'TIFF'] as $f) {
  if (!in_array($f, Imagick::queryFormats($f))) { $ok[] = "$f:n/a"; continue; }
  $c = clone $im; $c->setImageFormat($f); $blob = $c->getImageBlob(); $r = new Imagick(); $r->readImageBlob($blob);
  $ok[] = $f . ':' . ($r->getImageWidth() == 120 && $r->getImageHeight() == 80 ? 'ok' : 'FAIL');
}
$v = Imagick::getVersion();
echo 'IMAGICK ', phpversion(), ' ext ', phpversion('imagick'), ' | ', $v['versionString'], ' | ', implode(' ', $ok), "\n";
PHP
R=0
for v in $(ls /work/pecl/out/$C/php-imagick/packages | sed -n 's/^php\([0-9]\.[0-9]\)-imagick_.*/\1/p' | sort -V); do
  apt-get -y -q install --no-install-recommends php$v-cli php$v-imagick >/tmp/i.log 2>&1 || { echo "php$v: INSTALL FAIL"; tail -5 /tmp/i.log; R=1; continue; }
  SO=$(php$v -r 'echo ini_get("extension_dir");')/imagick.so
  L=$(ldd $SO | grep -o '/usr/lib/php-cldn/imagemagick/lib/libMagickWand[^ ]*' | head -1)
  O=$(php$v /t.php 2>&1); echo "php$v: $O | wand=${L:-NOT-PRIVATE}"
  echo "$O" | grep -q '^IMAGICK' && ! echo "$O" | grep -q FAIL && [ -n "$L" ] || R=1
done
dpkg -l | grep -iE 'libmagick(core|wand)' | grep -v php-cldn && { echo "system ImageMagick installed!"; R=1; } || echo "no system ImageMagick installed (private copy only)"
[ $R = 0 ] && echo IMAGICK_TEST_OK || echo IMAGICK_TEST_FAIL

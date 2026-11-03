#!/bin/bash
# Fresh container of the release: install phpXY-php-cli + phpXY-php-pecl-imagick (with the private ImageMagick) from
# the local build outputs and exercise imagick. usage: test-imagick-rpm.sh <XY...>
FED=$(rpm -E '%{?fedora}'); if [ -n "$FED" ]; then OS=fc$FED; else EL=$(rpm -E %rhel); OS=el$EL; fi
if [ "$OS" = el6 ]; then . /work/el6-repos.sh >/dev/null 2>&1; PM=yum; elif [ "$OS" = el7 ]; then V=https://archive.kernel.org/centos-vault/7.9.2009
  sed -i -e 's|^mirrorlist=|#mirrorlist=|' -e "s|^#\s*baseurl=http://mirror.centos.org/centos/\$releasever|baseurl=$V|" /etc/yum.repos.d/CentOS-*.repo; PM=yum
else PM=dnf; [ -n "$FED" ] || $PM -y -q install epel-release >/dev/null 2>&1; fi
$PM -y -q install createrepo_c >/dev/null 2>&1 || $PM -y -q install createrepo >/dev/null 2>&1
# as a real user: EPEL where the website requires it (EL7: archived) and php-repos.clouding.io for this release; the
# new local build outputs on top
if [ "$OS" = el7 ]; then yum -y -q install epel-release >/dev/null 2>&1
  sed -i -e 's|^metalink=|#metalink=|' -e 's|^#baseurl=http://download.fedoraproject.org/pub/epel|baseurl=https://archives.fedoraproject.org/pub/archive/epel|' /etc/yum.repos.d/epel*.repo; fi
case $OS in fc*) RP=fedora/${OS#fc};; *) RP=el/${OS#el};; esac
printf '[php-repos]\nname=php-repos.clouding.io\nbaseurl=https://php-repos.clouding.io/%s/x86_64/\ngpgcheck=0\npriority=10\n' $RP > /etc/yum.repos.d/php-repos.repo
mkdir -p /cldnlocal; for v in "$@"; do for d in /work/rpm/out/$OS/php$v /work/rpm/out/$OS/php$v-pecl/* /work/pecl/out/$OS/php$v/*; do cp $d/*.rpm /cldnlocal/ 2>/dev/null; done; done
for d in /work/rpm/out/$OS/deps/* /work/pecl/out/$OS/privlibs; do cp $d/*.rpm /cldnlocal/ 2>/dev/null; done
rm -f /cldnlocal/*debug* /cldnlocal/*.src.rpm /cldnlocal/*-devel-*; (createrepo_c -q /cldnlocal 2>/dev/null || createrepo -q /cldnlocal)
printf '[cldnlocal]\nname=local\nbaseurl=file:///cldnlocal\ngpgcheck=0\npriority=1\n' > /etc/yum.repos.d/cldnlocal.repo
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
for v in "$@"; do
  $PM -y -q install php$v-php-cli php$v-php-pecl-imagick >/tmp/i.log 2>&1 || { echo "php$v: INSTALL FAIL"; tail -6 /tmp/i.log; R=1; continue; }
  B=/opt/remi/php$v/root/usr/bin/php; SO=$($B -r 'echo ini_get("extension_dir");')/imagick.so
  L=$(ldd $SO | grep -o '/usr/lib64/php-cldn/imagemagick/lib/libMagickWand[^ ]*' | head -1)
  O=$($B /t.php 2>&1); echo "php$v: $O | wand=${L:-NOT-PRIVATE}"
  echo "$O" | grep -q '^IMAGICK' && ! echo "$O" | grep -q FAIL && [ -n "$L" ] || R=1
done
rpm -qa | grep -iE '^ImageMagick' && { echo "system ImageMagick installed!"; R=1; } || echo "no system ImageMagick installed (private copy only)"
[ $R = 0 ] && echo IMAGICK_TEST_OK || echo IMAGICK_TEST_FAIL

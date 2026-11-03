# php-pecl-imagick (built --with im6): against the private ImageMagick 6 (php-cldn-imagemagick, /usr/lib64/php-cldn/
# imagemagick) through the extension's RPATH instead of the system ImageMagick6; explicit dependency on the private copy
P=/usr/lib64/php-cldn/imagemagick
sed -i -E 's/^BuildRequires: ImageMagick6-devel.*/BuildRequires: php-cldn-imagemagick-devel/' $S; grep -q '^BuildRequires: php-cldn-imagemagick-devel' $S
sed -i -E "s#--with-imagick=%\{_root_prefix\}#--with-imagick=$P#g" $S; grep -q -- "--with-imagick=$P" $S
sed -i -E "s#^(%global buildver +)%\(pkg-config #\1%(PKG_CONFIG_PATH=$P/lib/pkgconfig pkg-config #" $S
$PY /work/pecl/rpm/tweaks/php-pecl-imagick-requires.py $S
sed -i -E "s#^%build\$#%build\nexport PKG_CONFIG_PATH=$P/lib/pkgconfig\nexport LDFLAGS=\"%{?__global_ldflags} -Wl,-rpath,$P/lib\"#" $S
grep -nE 'php-cldn|requires_exclude|rpath' $S
CLDN_NOTE="- build-env: built --with im6 against the private ImageMagick 6 (php-cldn-imagemagick: Debian 12's
  security-maintained ImageMagick 6.9.11.60 under /usr/lib64/php-cldn/imagemagick, found through the
  extension's RPATH; the system ImageMagick is neither used nor replaced)"
# build-env (documented): EL6/EL7's rpm has no forge macros (%forgemeta / %forgesource / %forgesetup): the same
# tarball (imagick-<version>.tar.gz, shipped in Remi's source RPM) named and unpacked explicitly
if [ -z "$FED" ] && [ "${EL:-99}" -le 7 ]; then
  sed -i -E '/^%forgemeta$/d; s/^Source0: +%\{forgesource\}$/Source0:       imagick-%{upstream_version}.tar.gz/; s/^%forgesetup$/%setup -q -n imagick-%{upstream_version}/' $S
  ! grep -qE '%forge(meta|source|setup)' $S; grep -nE '^Source0|^%setup' $S
  CLDN_NOTE="$CLDN_NOTE
- EL$EL build-env: the source tarball named and unpacked explicitly (no forge macros in this rpm)"
fi

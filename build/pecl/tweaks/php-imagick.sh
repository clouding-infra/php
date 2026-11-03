# php-imagick: built against the private ImageMagick 6 (php-cldn-imagemagick, /usr/lib/php-cldn/imagemagick), found
# through the extension's RPATH; the system ImageMagick (if any) is neither used nor replaced
sed -i -E 's/libmagickwand-7\.q16-dev \| libmagickwand-6\.q16-dev \| libmagickwand-dev/php-cldn-imagemagick-dev/' debian/control debian/control.in
grep -q 'php-cldn-imagemagick-dev' debian/control
export PECL_CONFIGURE_MAINT_APPEND="--with-imagick=/usr/lib/php-cldn/imagemagick"
export DEB_LDFLAGS_APPEND="-Wl,-rpath,/usr/lib/php-cldn/imagemagick/lib"
TWEAKNOTE=" Build-env: ImageMagick from the private php-cldn-imagemagick (Debian 12's security-maintained ImageMagick 6.9.11.60 under /usr/lib/php-cldn/imagemagick, used through the extension's RPATH; the system ImageMagick is not used or replaced)."

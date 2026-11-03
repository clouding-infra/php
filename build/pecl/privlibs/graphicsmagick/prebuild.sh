# Sourced by build-privlib.sh before the build (build container only).
PRENOTE=""
# (soname majors of the libraries, for the shlibs file)
SOMAJOR=3
SOMAJOR_libGraphicsMagick=3
SOMAJOR_libGraphicsMagickWand=2
# Debian 7 wheezy / Ubuntu 12.04 precise: libwebp 0.1.3 is too old for GraphicsMagick's WebP coder: built without WebP
if [ "$C" = wheezy ]; then export GM_EXTRA=--without-webp; PRENOTE=" Debian 7 wheezy / Ubuntu 12.04 precise: built without the WebP format (libwebp 0.1.3 is too old); all other formats unchanged."; fi

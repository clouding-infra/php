# Sourced by build-privlib.sh before the build (build container only).
PRENOTE=""
if [ "$C" = wheezy ]; then
  # wheezy's libtiff 3.9 lacks the libtiff 4 API that ImageMagick 6.9.11's TIFF coder needs: built without the TIFF
  # format on Debian 7 wheezy / Ubuntu 12.04 precise (every other format unchanged)
  export IM_WITHOUT_TIFF=1
  # (also used for Ubuntu 12.04 precise, which has no libjbig0: no JBIG format)
  export IM_WITHOUT_JBIG=1
  # glibc 2.13: clock_gettime() is in librt
  export LIBS="-lrt"
  PRENOTE=" Debian 7 wheezy / Ubuntu 12.04 precise: built without the TIFF format (wheezy's libtiff 3.9 lacks the libtiff 4 API that this ImageMagick needs); no JBIG (Ubuntu 12.04 precise has no libjbig0); all other formats are unchanged. Linked with -lrt (glibc 2.13 has clock_gettime() in librt)."
fi

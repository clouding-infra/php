-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: imagemagick
Binary: imagemagick-6-common, imagemagick-6-doc, libmagickcore-6-headers, libmagickwand-6-headers, libmagick++-6-headers, libimage-magick-perl, libmagickcore-6-arch-config, imagemagick-6.q16, libmagickcore-6.q16-6, libmagickcore-6.q16-6-extra, libmagickcore-6.q16-dev, libmagickwand-6.q16-6, libmagickwand-6.q16-dev, libmagick++-6.q16-8, libmagick++-6.q16-dev, libimage-magick-q16-perl, imagemagick-6.q16hdri, libmagickcore-6.q16hdri-6, libmagickcore-6.q16hdri-6-extra, libmagickcore-6.q16hdri-dev, libmagickwand-6.q16hdri-6, libmagickwand-6.q16hdri-dev, libmagick++-6.q16hdri-8, libmagick++-6.q16hdri-dev, libimage-magick-q16hdri-perl, imagemagick-common, imagemagick-doc, perlmagick, libmagickcore-dev, libmagickwand-dev, libmagick++-dev, imagemagick
Architecture: any all
Version: 8:6.9.11.60+dfsg-1.6+deb12u14
Maintainer: ImageMagick Packaging Team <pkg-gmagick-im-team@lists.alioth.debian.org>
Uploaders: Luciano Bello <luciano@debian.org>, Bastien Roucariès <rouca@debian.org>
Homepage: https://www.imagemagick.org/
Standards-Version: 4.3.0
Vcs-Browser: https://salsa.debian.org/debian/imagemagick
Vcs-Git: https://salsa.debian.org/debian/imagemagick.git
Testsuite: autopkgtest
Testsuite-Triggers: busybox, curl, gsfonts, iproute2, libaliased-perl, netpbm
Build-Depends: debhelper (>= 11), dh-exec, g++ (>= 4:7), pkg-config, libltdl-dev, chrpath, libfftw3-dev, liblcms2-dev, liblqr-1-0-dev, libfreetype6-dev, libfontconfig1-dev, gsfonts, zlib1g-dev, liblzma-dev, libbz2-dev, libx11-dev, libxext-dev, libxt-dev, ghostscript, libdjvulibre-dev, libexif-dev, libjpeg-dev, libopenjp2-7-dev, libopenexr-dev, libperl-dev, libpng-dev, libtiff-dev, libwmf-dev, libheif-dev, libwebp-dev, libpango1.0-dev, librsvg2-bin, librsvg2-dev, libxml2-dev, pkg-kde-tools, dpkg-dev (>= 1.17.6)
Build-Depends-Indep: doxygen, doxygen-latex, graphviz, libxml2-utils, xsltproc, jdupes
Package-List:
 imagemagick deb oldlibs optional arch=any
 imagemagick-6-common deb graphics optional arch=all
 imagemagick-6-doc deb doc optional arch=all
 imagemagick-6.q16 deb graphics optional arch=any
 imagemagick-6.q16hdri deb graphics optional arch=any
 imagemagick-common deb oldlibs optional arch=all
 imagemagick-doc deb oldlibs optional arch=all
 libimage-magick-perl deb perl optional arch=all
 libimage-magick-q16-perl deb perl optional arch=any
 libimage-magick-q16hdri-perl deb perl optional arch=any
 libmagick++-6-headers deb libdevel optional arch=all
 libmagick++-6.q16-8 deb libs optional arch=any
 libmagick++-6.q16-dev deb libdevel optional arch=any
 libmagick++-6.q16hdri-8 deb libs optional arch=any
 libmagick++-6.q16hdri-dev deb libdevel optional arch=any
 libmagick++-dev deb oldlibs optional arch=all
 libmagickcore-6-arch-config deb libdevel optional arch=any
 libmagickcore-6-headers deb libdevel optional arch=all
 libmagickcore-6.q16-6 deb libs optional arch=any
 libmagickcore-6.q16-6-extra deb libs optional arch=any
 libmagickcore-6.q16-dev deb libdevel optional arch=any
 libmagickcore-6.q16hdri-6 deb libs optional arch=any
 libmagickcore-6.q16hdri-6-extra deb libs optional arch=any
 libmagickcore-6.q16hdri-dev deb libdevel optional arch=any
 libmagickcore-dev deb oldlibs optional arch=all
 libmagickwand-6-headers deb libdevel optional arch=all
 libmagickwand-6.q16-6 deb libs optional arch=any
 libmagickwand-6.q16-dev deb libdevel optional arch=any
 libmagickwand-6.q16hdri-6 deb libs optional arch=any
 libmagickwand-6.q16hdri-dev deb libdevel optional arch=any
 libmagickwand-dev deb oldlibs optional arch=all
 perlmagick deb oldlibs optional arch=all
Checksums-Sha1:
 824a63dce5e54bd8b78077d671d8ab06300a8848 9395144 imagemagick_6.9.11.60+dfsg.orig.tar.xz
 008f377105d2a1abac39073451ba84810840d456 396012 imagemagick_6.9.11.60+dfsg-1.6+deb12u14.debian.tar.xz
Checksums-Sha256:
 472fb516df842ee9c819ed80099c188463b9e961303511c36ae24d0eaa8959c4 9395144 imagemagick_6.9.11.60+dfsg.orig.tar.xz
 800c89ffaeaff9aaed01e8a3c2d07517845519a80d351ffd9bdc9db2e6ffbbae 396012 imagemagick_6.9.11.60+dfsg-1.6+deb12u14.debian.tar.xz
Files:
 8b8f7b82bd1299cf30aa3c488c46a3cd 9395144 imagemagick_6.9.11.60+dfsg.orig.tar.xz
 181a3d5672337e1cf7b88577ea98d01e 396012 imagemagick_6.9.11.60+dfsg-1.6+deb12u14.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEXQGHuUCiRbrXsPVqADoaLapBCF8FAmrejaIACgkQADoaLapB
CF8cvA/6AoFCgGtbkyOT5CAfHlt2YZ82YXNsJGH41HMB1I/YnqsJ7qHr4bQI32jJ
nocUPGkaLux6uNACC4ZjO1INoC4vZrPFB+kvpdp55PdNUSkSXtVyQIo/U0f8M460
Dx1tVtYNFJoM43KZ8dUcjpGxlwMlvUT6j6j4B4yJ+BBejTQUt3hvnqMCUS8eX92v
qBiCfpXl2ecTAFT7lq+WVZNfg+ITQm6K4CDVEnQ8ia/pWqM0AkOga9CA0XDk73XF
AWSufpGhyCPNBB4LIT9vUid2Csg84KODOPrd97cGw3BdXBzd1YthPH5LBU1fxz4w
oOycPtzkkejQ01eF7IlIxhrvRhq7arKYg5pqq1UC9F9uysdriKh4uUvoIhq6kF3/
c5LKVZX6R1MzmoBlyrSLG1N/x+iZeXFeY99UNgxd97oD2DbBJ/CDTaQ4QMdGhVGg
wjkAfaCNu6NaCUWfISXHDJCK3/W+kcq1RfctkeFwoqcmtm1uoHqg/5ZU3+6cAOxT
BD/+xYuX2X2vPvEUCPyAFjfSP8fifczwQ6RZY7/DrKd/bf18jRdtZ2pZ2MR94IM+
lFJCxGD0Qkvjifmwekk3yZ/+O33y+FrT5NFvmNcZ+uksMxhMrrxhxUCvwR82f2Oc
e8R1fHZbt65K+Nabbs1mwc4PRlOwo9ZIhWV7vjYNQb5dP4nmsuQ=
=z6in
-----END PGP SIGNATURE-----

Format: 3.0 (quilt)
Source: curl
Binary: curl, libcurl3, libcurl3-gnutls, libcurl3-nss, libcurl4-openssl-dev, libcurl4-gnutls-dev, libcurl4-nss-dev, libcurl4-doc
Architecture: any all
Version: 7.68.0-1ubuntu2.25+ubuntu16.04.1+cldn2
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Homepage: http://curl.haxx.se
Standards-Version: 4.5.0
Vcs-Browser: https://salsa.debian.org/debian/curl
Vcs-Git: https://salsa.debian.org/debian/curl.git
Build-Depends: debhelper (>= 10), autoconf, automake, ca-certificates, dh-exec, dpkg-dev (>= 1.17.14~), groff-base, libgnutls28-dev, libidn2-0-dev, libkrb5-dev, libldap2-dev, libnss3-dev, libpsl-dev, librtmp-dev (>= 2.4+20131018.git79459a2-3~), libssl-dev, libtool, python3:native, quilt, zlib1g-dev
Build-Conflicts: autoconf2.13, automake1.4
Package-List:
 curl deb web optional arch=any
 libcurl3 deb libs optional arch=any
 libcurl3-gnutls deb libs optional arch=any
 libcurl3-nss deb libs optional arch=any
 libcurl4-doc deb doc optional arch=all
 libcurl4-gnutls-dev deb libdevel optional arch=any
 libcurl4-nss-dev deb libdevel optional arch=any
 libcurl4-openssl-dev deb libdevel optional arch=any
Checksums-Sha1:
 a7cae167ad44e81337d904877be4d6afcdb4da8c 4096350 curl_7.68.0.orig.tar.gz
 493f302e5758a0faeafe592a3f1ce6041495c4dc 77824 curl_7.68.0-1ubuntu2.25+ubuntu16.04.1+cldn2.debian.tar.xz
Checksums-Sha256:
 1dd7604e418b0b9a9077f62f763f6684c1b092a7bc17e3f354b8ad5c964d7358 4096350 curl_7.68.0.orig.tar.gz
 6a530fb0439b0e5211f8294b60211e6f4f19552db871c01bccad89a218783b26 77824 curl_7.68.0-1ubuntu2.25+ubuntu16.04.1+cldn2.debian.tar.xz
Files:
 f68d6f716ff06d357f476ea4ea57a3d6 4096350 curl_7.68.0.orig.tar.gz
 18acc8cfeba4cab63ca55ae9ab7df12f 77824 curl_7.68.0-1ubuntu2.25+ubuntu16.04.1+cldn2.debian.tar.xz
Original-Maintainer: Alessandro Ghedini <ghedo@debian.org>

Format: 3.0 (quilt)
Source: curl
Binary: curl, libcurl3, libcurl3-gnutls, libcurl3-nss, libcurl4-openssl-dev, libcurl4-gnutls-dev, libcurl4-nss-dev, libcurl4-doc
Architecture: any all
Version: 7.68.0-1ubuntu2.25+debian9.1+cldn2
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Homepage: http://curl.haxx.se
Standards-Version: 4.5.0
Vcs-Browser: https://salsa.debian.org/debian/curl
Vcs-Git: https://salsa.debian.org/debian/curl.git
Build-Depends: debhelper (>= 10), autoconf, automake, ca-certificates, dh-exec, dpkg-dev (>= 1.17.14~), groff-base, libgnutls28-dev, libidn2-0-dev, libkrb5-dev, libldap2-dev, libnghttp2-dev, libnss3-dev, libpsl-dev, librtmp-dev (>= 2.4+20131018.git79459a2-3~), libssh2-1-dev, libssl1.0-dev, libtool, python3:native, quilt, zlib1g-dev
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
 0ca5436458fa7235cdf1178826d1f7c5f8730732 77592 curl_7.68.0-1ubuntu2.25+debian9.1+cldn2.debian.tar.xz
Checksums-Sha256:
 1dd7604e418b0b9a9077f62f763f6684c1b092a7bc17e3f354b8ad5c964d7358 4096350 curl_7.68.0.orig.tar.gz
 aaf8e2bb361198fa622da6627433a922d25d332c1987d4f640b19c972cb5bfed 77592 curl_7.68.0-1ubuntu2.25+debian9.1+cldn2.debian.tar.xz
Files:
 f68d6f716ff06d357f476ea4ea57a3d6 4096350 curl_7.68.0.orig.tar.gz
 15817a26738ad9c52746ae29ce86958b 77592 curl_7.68.0-1ubuntu2.25+debian9.1+cldn2.debian.tar.xz
Original-Maintainer: Alessandro Ghedini <ghedo@debian.org>

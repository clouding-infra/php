Format: 3.0 (quilt)
Source: openssl
Binary: openssl, libssl1.1, libcrypto1.1-udeb, libssl1.1-udeb, libssl-dev, libssl-doc
Architecture: any all
Version: 1.1.1w-0+deb11u8+debian7.1+cldn1
Maintainer: Debian OpenSSL Team <pkg-openssl-devel@lists.alioth.debian.org>
Uploaders: Christoph Martin <christoph.martin@uni-mainz.de>, Kurt Roeckx <kurt@roeckx.be>, Sebastian Andrzej Siewior <sebastian@breakpoint.cc>
Homepage: https://www.openssl.org/
Standards-Version: 4.5.0
Vcs-Browser: https://salsa.debian.org/debian/openssl
Vcs-Git: https://salsa.debian.org/debian/openssl.git
Build-Depends: debhelper (>= 9), m4, bc, dpkg-dev (>= 1.15.7)
Package-List: 
 libcrypto1.1-udeb udeb debian-installer optional
 libssl-dev deb libdevel optional
 libssl-doc deb doc optional
 libssl1.1 deb libs optional
 libssl1.1-udeb udeb debian-installer optional
 openssl deb utils optional
Checksums-Sha1: 
 76fbf3ca4370e12894a408ef75718f32cdab9671 9893384 openssl_1.1.1w.orig.tar.gz
 f4cd3b56d5e53333cb9487858cb5f8b435f5cb25 150064 openssl_1.1.1w-0+deb11u8+debian7.1+cldn1.debian.tar.gz
Checksums-Sha256: 
 cf3098950cb4d853ad95c0841f1f9c6d3dc102dccfcacd521d93925208b76ac8 9893384 openssl_1.1.1w.orig.tar.gz
 d83a5dabd4372ff0b484a90aa087622e630b01c24fe79c20ee8cd73e4514f8b9 150064 openssl_1.1.1w-0+deb11u8+debian7.1+cldn1.debian.tar.gz
Files: 
 3f76825f195e52d4b10c70040681a275 9893384 openssl_1.1.1w.orig.tar.gz
 181f9103cc7d7ec873c0fb8939579f25 150064 openssl_1.1.1w-0+deb11u8+debian7.1+cldn1.debian.tar.gz

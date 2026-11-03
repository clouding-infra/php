-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: brotli
Binary: python3-brotli, brotli, libbrotli-dev, libbrotli1
Architecture: any
Version: 1.0.9-2+deb12u1
Maintainer: Tomasz Buchert <tomasz@debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>
Homepage: https://github.com/google/brotli
Standards-Version: 4.5.0
Vcs-Browser: https://salsa.debian.org/debian/brotli
Vcs-Git: https://salsa.debian.org/debian/brotli.git
Testsuite: autopkgtest
Testsuite-Triggers: python3-all
Build-Depends: cmake, debhelper (>= 13), debhelper-compat (= 13), dh-python <!nopython>, libpython3-all-dev <!nopython>, python3-all-dev:any <!nopython>, python3-setuptools <!nopython>, python3:any <!nopython>
Package-List:
 brotli deb utils optional arch=any
 libbrotli-dev deb libdevel optional arch=any
 libbrotli1 deb libs optional arch=any
 python3-brotli deb python optional arch=any profile=!nopython profile:v1=!nopython
Checksums-Sha1:
 ddfefdf2593b3f03eec221a7f4ceaa710e5a2e6b 486984 brotli_1.0.9.orig.tar.gz
 2a9cee95dc9b2ee586c79c912083216644cd4436 7828 brotli_1.0.9-2+deb12u1.debian.tar.xz
Checksums-Sha256:
 f9e8d81d0405ba66d181529af42a3354f838c939095ff99930da6aa9cdf6fe46 486984 brotli_1.0.9.orig.tar.gz
 110534b0960a4d013942f48c5dcdee34d39501fcb40cd24106e160ad233cc8be 7828 brotli_1.0.9-2+deb12u1.debian.tar.xz
Files:
 c2274f0c7af8470ad514637c35bcee7d 486984 brotli_1.0.9.orig.tar.gz
 dd18d98a9e7814c82efd2bef655664f5 7828 brotli_1.0.9-2+deb12u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iIwEARYKADQWIQR+lHTq7mkJOyB6t2Un3j1FEEiG7wUCatu6RxYcc2FudGlhZ29y
ckByaXNldXAubmV0AAoJECfePUUQSIbvDEYBAL7Kds2SDr7ucY+ec7f+a1+wD8EB
mv7tY27Fw4rBMfZkAQDYvHDU6V0bz0KcllQwZKQp4Sjae8ywnL9WgPaSvYiZDQ==
=2U00
-----END PGP SIGNATURE-----

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: protobuf
Binary: ruby-google-protobuf, libprotobuf32, libprotobuf-lite32, libprotobuf-dev, libprotoc32, libprotoc-dev, protobuf-compiler, python3-protobuf, libprotobuf-java, elpa-protobuf-mode, php-google-protobuf
Architecture: any all
Version: 3.21.12-3+deb12u1
Maintainer: Laszlo Boszormenyi (GCS) <gcs@debian.org>
Homepage: https://github.com/google/protobuf/
Standards-Version: 4.6.1
Testsuite: autopkgtest
Testsuite-Triggers: build-essential, default-jdk, make, pkg-config, python3, zlib1g-dev
Build-Depends: debhelper-compat (= 13), dh-elpa [amd64 arm64 armel armhf i386 mips64el mipsel ppc64el s390x hppa ppc64 riscv64 sh4 sparc64 x32], zlib1g-dev, libgmock-dev <!nocheck>, libgtest-dev <!nocheck>, dh-sequence-python3 <!nopython>, python3-all:any <!nopython>, libpython3-all-dev <!nopython>, python3-setuptools <!nopython>, python3-six <!nopython>, xmlto, unzip <!nocheck>, rake-compiler <!noruby>, gem2deb <!noruby>, pkg-php-tools (>= 1.7~)
Build-Depends-Indep: ant, default-jdk, maven-repo-helper, libguava-java, libgoogle-gson-java
Package-List:
 elpa-protobuf-mode deb editors optional arch=all
 libprotobuf-dev deb libdevel optional arch=any
 libprotobuf-java deb java optional arch=all
 libprotobuf-lite32 deb libs optional arch=any
 libprotobuf32 deb libs optional arch=any
 libprotoc-dev deb libdevel optional arch=any
 libprotoc32 deb libs optional arch=any
 php-google-protobuf deb php optional arch=all
 protobuf-compiler deb devel optional arch=any
 python3-protobuf deb python optional arch=any profile=!nopython
 ruby-google-protobuf deb ruby optional arch=any profile=!noruby
Checksums-Sha1:
 7aec582dff3ab784ca7d2a2c99e59c64e8866fb5 5141502 protobuf_3.21.12.orig.tar.gz
 30d1134509211b033bbd70b82053866534eac22a 46240 protobuf_3.21.12-3+deb12u1.debian.tar.xz
Checksums-Sha256:
 930c2c3b5ecc6c9c12615cf5ad93f1cd6e12d0aba862b572e076259970ac3a53 5141502 protobuf_3.21.12.orig.tar.gz
 49cdad49801545cb797355af19fbd6b3627084c6549f629512faaa4e25dd5647 46240 protobuf_3.21.12-3+deb12u1.debian.tar.xz
Files:
 d38562490234d8080bdbe8eb7baf937a 5141502 protobuf_3.21.12.orig.tar.gz
 e8580bcac9651c4bedd80b25b9df28e0 46240 protobuf_3.21.12-3+deb12u1.debian.tar.xz
Ruby-Versions: all

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEOvp1f6xuoR0v9F3wiNJCh6LYmLEFAmpG0hQACgkQiNJCh6LY
mLHXrA/+MJvFNzThyGhzVzXBHjsf0UdgaNIc2FLJKHASjOzmZ2RkSvScCpL7Mw4J
lPoPeZhS/sXPoPvbidxDqhncC8bfGgoAwQmKHO+aND9sZNOAe+OV8uL7fZ2dPHML
MPWuvzUAg/9iQhZ1kEZJ2XbO7+4BpVQHnqRP/ZS9Di79/TP5iXWpVdCGlERNCODT
E+rNw4lSBOt1muFcylJYVyw8DR+zjsdLpT8BtGB0SQB3GRWIltPyTrQ71jslWGfQ
Es3jk8mxqKajeq3h/cnd/grJ0Te8O0/fgFBITvmYUPrRSUmvJTRQL8SnYs65ckUS
mdm+fiw/wMlGxFzVIUGt3eYtkK+tULT3pSf3F7V2XvuRN4H0Rm8flgmoSzvBiW/K
2bjPhFNAR7RHodF1dE6YQdxiH1qaGup4JxqmgPZZmlgAfB9pKSc0WAS65ODDsYd7
EkOF0S/OeVMayltkwY/DXWbePD4wd8eR25VCUKiiz0RrS2UDiwN9jGsjlGto0TfR
GytfzQpyvqjLaywQCCPx2e5D3QC07QgdhHGXM1EkB9iwli4u3Un7XDsnRYxGyKRN
r15d4wmVhTyJ+7C5UwtEdw0CZipjAbOl73E9dEDmUD26CZrH7XnxWKh5pcBIR27l
4JeRuNzErqI3Fyji67xs19vR3RXQ99Y9RaWI74Xx0J8fr9fHqK4=
=EYFP
-----END PGP SIGNATURE-----

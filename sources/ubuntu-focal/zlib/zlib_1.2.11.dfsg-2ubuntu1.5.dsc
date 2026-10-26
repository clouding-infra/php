-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: zlib
Binary: zlib1g, zlib1g-dev, zlib1g-udeb, lib64z1, lib64z1-dev, lib32z1, lib32z1-dev, libn32z1, libn32z1-dev, libx32z1, libx32z1-dev
Architecture: any
Version: 1:1.2.11.dfsg-2ubuntu1.5
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Homepage: http://zlib.net/
Standards-Version: 3.9.8
Build-Depends: debhelper (>= 8.1.3~), gcc-multilib [amd64 i386 kfreebsd-amd64 mips mipsel powerpc ppc64 s390 sparc s390x mipsn32 mipsn32el mipsr6 mipsr6el mipsn32r6 mipsn32r6el mips64 mips64el mips64r6 mips64r6el x32] <!nobiarch>, dpkg-dev (>= 1.16.1)
Package-List:
 lib32z1 deb libs optional arch=amd64,ppc64,kfreebsd-amd64,s390x profile=!nobiarch
 lib32z1-dev deb libdevel optional arch=amd64,ppc64,kfreebsd-amd64,s390x profile=!nobiarch
 lib64z1 deb libs optional arch=sparc,s390,i386,powerpc,mips,mipsel,mipsn32,mipsn32el,mipsr6,mipsr6el,mipsn32r6,mipsn32r6el,x32 profile=!nobiarch
 lib64z1-dev deb libdevel optional arch=sparc,s390,i386,powerpc,mips,mipsel,mipsn32,mipsn32el,mipsr6,mipsr6el,mipsn32r6,mipsn32r6el,x32 profile=!nobiarch
 libn32z1 deb libs optional arch=mips,mipsel profile=!nobiarch
 libn32z1-dev deb libdevel optional arch=mips,mipsel profile=!nobiarch
 libx32z1 deb libs optional arch=amd64,i386
 libx32z1-dev deb libdevel optional arch=amd64,i386
 zlib1g deb libs required arch=any
 zlib1g-dev deb libdevel optional arch=any
 zlib1g-udeb udeb debian-installer optional arch=any
Checksums-Sha1:
 1b7f6963ccfb7262a6c9d88894d3a30ff2bf2e23 370248 zlib_1.2.11.dfsg.orig.tar.gz
 8a3b7789504dace1ef6a6da4a96e74b072bb6262 56436 zlib_1.2.11.dfsg-2ubuntu1.5.debian.tar.xz
Checksums-Sha256:
 80c481411a4fe8463aeb8270149a0e80bb9eaf7da44132b6e16f2b5af01bc899 370248 zlib_1.2.11.dfsg.orig.tar.gz
 09b9d80f1c3a02f7019a3991fedf7679a21092c57eaf8eb4bf58eee709b22ef9 56436 zlib_1.2.11.dfsg-2ubuntu1.5.debian.tar.xz
Files:
 2950b229ed4a5e556ad6581580e4ab2c 370248 zlib_1.2.11.dfsg.orig.tar.gz
 a1090d6637c7cf57d64e8f54675d0ac9 56436 zlib_1.2.11.dfsg-2ubuntu1.5.debian.tar.xz
Original-Maintainer: Mark Brown <broonie@debian.org>

-----BEGIN PGP SIGNATURE-----

iQFRBAEBCgA7FiEEYrygdx1GDec9TV8EZ0GeRcM5nt0FAmNJ03MdHHJvZHJpZ28u
emFpZGVuQGNhbm9uaWNhbC5jb20ACgkQZ0GeRcM5nt2xtgf/UJRT2U+j5fF4yg2+
YeIwe/D2qJuNL+gPkp4CluFIR2rVq/KLL4DrtJQMnGg+X6eCy3eApTc3Vve6fx9K
uGAiKk7YeTStMTQuhMB4OZ7LhqLqyxXeWyI6j8LVt/mzQ9df5wT0tRPa4wVVBTqA
27dMVKefxatTy4ozRqG2bnETIrAcfFCRkr6c+guSnZ+sJ5XNH0HWBJVmYhglT4mh
7LuyL9t0yc+O/iDEgL893qIxvYCWvQqtLyNgcgJV7PojbkBX8cNBN/LBlAQIyv0l
sy3hRwvYPzLfo2rRTY3k0WuuYb9/rNwfvWWAquf/0J2wJ4dvfYyR2bbVjWD7HlVP
NYQJlQ==
=Gzds
-----END PGP SIGNATURE-----

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: gearmand
Binary: libgearman8, libgearman-dev, libgearman-doc, gearman-job-server, gearman-tools, gearman
Architecture: any all
Version: 1.1.20+ds-1
Maintainer: Alexandre Mestiashvili <mestia@debian.org>
Uploaders: Clint Byrum <spamaps@debian.org>, Ondřej Surý <ondrej@debian.org>
Homepage: http://launchpad.net/gearmand
Standards-Version: 4.6.2
Vcs-Browser: https://salsa.debian.org/debian/gearmand
Vcs-Git: https://salsa.debian.org/debian/gearmand.git
Testsuite: autopkgtest
Testsuite-Triggers: perl, procps, sharness
Build-Depends: autoconf, automake, chrpath, debhelper-compat (= 10), default-libmysqlclient-dev, gperf, lcov, libboost-program-options-dev, libboost-system-dev, libboost-thread-dev, libcurl4-gnutls-dev, libevent-dev, libhiredis-dev, libltdl-dev, libmemcached-dev, libpq-dev, libsasl2-dev, libsqlite3-dev, libtool, memcached, pkg-config, procps, python3-sphinx, sharness, systemtap-sdt-dev [amd64 armel armhf i386 ia64 powerpc s390], uuid-dev
Package-List:
 gearman deb misc optional arch=all
 gearman-job-server deb misc optional arch=any
 gearman-tools deb misc optional arch=any
 libgearman-dev deb libdevel optional arch=any
 libgearman-doc deb doc optional arch=all
 libgearman8 deb misc optional arch=any
Checksums-Sha1:
 a9d2261d19e7c7c4c4266812fdfd0c67208243c4 384276 gearmand_1.1.20+ds.orig.tar.xz
 bf5495bbccea767ef22f7bb07ed0af7188d2b743 21080 gearmand_1.1.20+ds-1.debian.tar.xz
Checksums-Sha256:
 f5e7f65a479982dac0c555ac30250b951faccd8bf35a9204ac6081734d81bf62 384276 gearmand_1.1.20+ds.orig.tar.xz
 0347f41f6c8bb377ac4ba2652f07f3a01bbdb32937ce597970c0fc73b0f0d760 21080 gearmand_1.1.20+ds-1.debian.tar.xz
Files:
 19d0052ad02829675281fd3cdc52e55a 384276 gearmand_1.1.20+ds.orig.tar.xz
 a71366fbdc51e849aad3d4056532fbe7 21080 gearmand_1.1.20+ds-1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEsaUesned0BdDzBm6HPeSERtSKLAFAmQMoNAACgkQHPeSERtS
KLAz2hAAultgADWDx0RcrqscTZzYV9Alv6K+0GaxHwrvKdt7ytfrhVJsexGneFx7
bqC9kd5CI1v6wdIzmqI7sdDngB8ciealqOCIGSuMUdWiQzLX89ZC00mqwjPmRvlB
TBsOS96JodLxfQ2dn00x/rC6CHBB+ZkqPr6MQlqq4lXQOjLFPFPOYkw1vMvuLU6z
GxcS7X/Kb637TdzfzdiRke/jos3/ueJty3sBH9rKARmU7YEizgBS55iGTiSIjpnc
m/wcJZQr5wIQqD2+Mbt/xau7eOgxSbrVN8yqA8ln6A8P2jzsKdydJBhVDp1Jg3Xu
zEKixiYfo+uiBvRnHnuy6bhEOlWuZe6209pBDVy/jKfvU4sYu43JAw0WWJw8vRBo
X/C/WwUcBzBNd28THQ76MI4PVEYYVfPl8lKEn/MuslpYMaalW7e1Rib21JDuWbj8
T0MJCeb/OEnZZKnOExHsEpDxnHrT9638sgz8vfpBmGiO9PweP9BFzmVJTKyFLUo9
o7s1AAmNt6peJBWCYCJDCsDZ38zg4MZM9D4fkrmxa4byatpR8G8NN5CYD9qmvFi5
1S7+s8C7WJ0Uz4q9Jrj5ayweEs5DfCu64rBJNej8/4uXWya2Og5tTsdk8dE+mCrR
PFrFWj+J6ok6HwpVtjoyxheorN8Hm2YiVVi3KWBNJDXA9HQs9Rs=
=e4qn
-----END PGP SIGNATURE-----

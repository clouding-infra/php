-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php7.3
Binary: libapache2-mod-php7.3, libphp7.3-embed, php7.3, php7.3-cgi, php7.3-cli, php7.3-dev, php7.3-fpm, php7.3-litespeed, php7.3-phpdbg, php7.3-xsl, php7.3-bcmath, php7.3-bz2, php7.3-common, php7.3-curl, php7.3-dba, php7.3-enchant, php7.3-gd, php7.3-gmp, php7.3-imap, php7.3-interbase, php7.3-intl, php7.3-json, php7.3-ldap, php7.3-mbstring, php7.3-mysql, php7.3-odbc, php7.3-opcache, php7.3-pgsql, php7.3-pspell, php7.3-readline, php7.3-recode, php7.3-snmp, php7.3-soap, php7.3-sqlite3, php7.3-sybase, php7.3-tidy, php7.3-xml, php7.3-xmlrpc, php7.3-zip
Architecture: any all
Version: 7.3.33-47+debsuryorg12.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/7.3
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/7.3
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, librecode-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev, libxmlrpc-epi-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php7.3 deb httpd optional arch=any
 libphp7.3-embed deb php optional arch=any
 php7.3 deb php optional arch=all
 php7.3-bcmath deb php optional arch=any
 php7.3-bz2 deb php optional arch=any
 php7.3-cgi deb php optional arch=any
 php7.3-cli deb php optional arch=any
 php7.3-common deb php optional arch=any
 php7.3-curl deb php optional arch=any
 php7.3-dba deb php optional arch=any
 php7.3-dev deb php optional arch=any
 php7.3-enchant deb php optional arch=any
 php7.3-fpm deb php optional arch=any
 php7.3-gd deb php optional arch=any
 php7.3-gmp deb php optional arch=any
 php7.3-imap deb php optional arch=any
 php7.3-interbase deb php optional arch=any
 php7.3-intl deb php optional arch=any
 php7.3-json deb php optional arch=any
 php7.3-ldap deb php optional arch=any
 php7.3-litespeed deb php optional arch=any
 php7.3-mbstring deb php optional arch=any
 php7.3-mysql deb php optional arch=any
 php7.3-odbc deb php optional arch=any
 php7.3-opcache deb php optional arch=any
 php7.3-pgsql deb php optional arch=any
 php7.3-phpdbg deb php optional arch=any
 php7.3-pspell deb php optional arch=any
 php7.3-readline deb php optional arch=any
 php7.3-recode deb php optional arch=any
 php7.3-snmp deb php optional arch=any
 php7.3-soap deb php optional arch=any
 php7.3-sqlite3 deb php optional arch=any
 php7.3-sybase deb php optional arch=any
 php7.3-tidy deb php optional arch=any
 php7.3-xml deb php optional arch=any
 php7.3-xmlrpc deb php optional arch=any
 php7.3-xsl deb php optional arch=all
 php7.3-zip deb php optional arch=any
Checksums-Sha1:
 d28e7e4bcfd2b4d344dde373064865fc63d7dbca 12143820 php7.3_7.3.33.orig.tar.xz
 f296ce4db528ecf3f76ccf7b0c4e3398d9de6fa0 850 php7.3_7.3.33.orig.tar.xz.asc
 164764b392ad5b8a06e5aabbf71256d3ed7fe545 350712 php7.3_7.3.33-47+debsuryorg12.1+1.debian.tar.xz
Checksums-Sha256:
 166eaccde933381da9516a2b70ad0f447d7cec4b603d07b9a916032b215b90cc 12143820 php7.3_7.3.33.orig.tar.xz
 3d15cc09b4c35343ad15fd80b681f126a8efec8efde757e21c04fd54a56ba8d4 850 php7.3_7.3.33.orig.tar.xz.asc
 a4f16f4d2f6d9d0a01138f35cb8442f35574f71d398cd07e3f9ce8d1db2e10a9 350712 php7.3_7.3.33-47+debsuryorg12.1+1.debian.tar.xz
Files:
 eeabb2140c04da85c86389197421f890 12143820 php7.3_7.3.33.orig.tar.xz
 cf49e6f80faff36d6e56fc75cbeb230e 850 php7.3_7.3.33.orig.tar.xz.asc
 2507e70d1900eaf40ee9d012fb1fd7fe 350712 php7.3_7.3.33-47+debsuryorg12.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmshnjdfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/ywBhAAupETD2QPA6LuCryfwC1V3IbO9YoaIjClMkD2knbVEZxhPoEl4kBPvIKF
KFg6dnSEz4DfzWLB0V5NHVBw2as6C8lmbQVeK4TRqL6P+1DA4Cu+xJ3gpe75Cmbc
PrHCw145f22/Bb/lqbEnIIbYeBFD+EnbWQogA1pANXiQUL+4vjCaXEKc0JmiVkCs
o2TsM/3+3X1x+Jb4vmQ0DvkipPGIAQcdbw0IdVSp9+220svEyiUoDDWucBwGth+i
WF9Mp7+CBGnIoEcN8r/CdwKSjVGNjDKpRqZDn+8dHsgpNrs9BiaqJrvg14P8uLBQ
GVb8nxzqNkC0i6+m8zAzV4Ldup+1cLFdYh9Upo2/KiLZHzh2M+kVpVjLlWsFyD8p
JoJfZdCQnb0OdtRCKD/eo2XgVmCxADthBfW0DuRbuB1CvG1duXySLJ5uc3NG++Xm
5140KaYWhPDhXIDfjqxaHMg+RigcEkvX3OZzK0rE5GJJGXDiYrSfIpcYQN8Sh+mp
T69aSAlWNbIGwf+LPvupr7IE3iOcKaFxWrXylczqZlMMO4f5Wb3eHsaqZjpZSAvh
eltsxGH/P/+5dX0U+ajldO6dI65CzMf3OUcbuT4dcSp5S+mrKVA5cM3OzBkdk8Mf
p9N+VwPMTXv4v2j62NusMQi+05tr7lNeAABVPFPsstxybIEkxC0=
=fboR
-----END PGP SIGNATURE-----

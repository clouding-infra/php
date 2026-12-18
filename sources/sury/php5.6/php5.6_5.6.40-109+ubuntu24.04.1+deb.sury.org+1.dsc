-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php5.6
Binary: libapache2-mod-php5.6, libphp5.6-embed, php5.6, php5.6-cgi, php5.6-cli, php5.6-dev, php5.6-fpm, php5.6-litespeed, php5.6-phpdbg, php5.6-xsl, php5.6-bcmath, php5.6-bz2, php5.6-common, php5.6-curl, php5.6-dba, php5.6-enchant, php5.6-gd, php5.6-gmp, php5.6-imap, php5.6-interbase, php5.6-intl, php5.6-json, php5.6-ldap, php5.6-mbstring, php5.6-mcrypt, php5.6-mysql, php5.6-odbc, php5.6-pgsql, php5.6-pspell, php5.6-readline, php5.6-recode, php5.6-snmp, php5.6-soap, php5.6-sqlite3, php5.6-sybase, php5.6-tidy, php5.6-xml, php5.6-xmlrpc, php5.6-zip, php5.6-opcache
Architecture: any all
Version: 5.6.40-109+ubuntu24.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/5.6
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/5.6
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, libmagic-dev, libmcrypt-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre3-dev (>= 2:8.35), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, librecode-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxmlrpc-epi-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php5.6 deb httpd optional arch=any
 libphp5.6-embed deb php optional arch=any
 php5.6 deb php optional arch=all
 php5.6-bcmath deb php optional arch=any
 php5.6-bz2 deb php optional arch=any
 php5.6-cgi deb php optional arch=any
 php5.6-cli deb php optional arch=any
 php5.6-common deb php optional arch=any
 php5.6-curl deb php optional arch=any
 php5.6-dba deb php optional arch=any
 php5.6-dev deb php optional arch=any
 php5.6-enchant deb php optional arch=any
 php5.6-fpm deb php optional arch=any
 php5.6-gd deb php optional arch=any
 php5.6-gmp deb php optional arch=any
 php5.6-imap deb php optional arch=any
 php5.6-interbase deb php optional arch=any
 php5.6-intl deb php optional arch=any
 php5.6-json deb php optional arch=any
 php5.6-ldap deb php optional arch=any
 php5.6-litespeed deb php optional arch=any
 php5.6-mbstring deb php optional arch=any
 php5.6-mcrypt deb php optional arch=any
 php5.6-mysql deb php optional arch=any
 php5.6-odbc deb php optional arch=any
 php5.6-opcache deb php optional arch=any
 php5.6-pgsql deb php optional arch=any
 php5.6-phpdbg deb php optional arch=any
 php5.6-pspell deb php optional arch=any
 php5.6-readline deb php optional arch=any
 php5.6-recode deb php optional arch=any
 php5.6-snmp deb php optional arch=any
 php5.6-soap deb php optional arch=any
 php5.6-sqlite3 deb php optional arch=any
 php5.6-sybase deb php optional arch=any
 php5.6-tidy deb php optional arch=any
 php5.6-xml deb php optional arch=any
 php5.6-xmlrpc deb php optional arch=any
 php5.6-xsl deb php optional arch=all
 php5.6-zip deb php optional arch=any
Checksums-Sha1:
 0403ae06273fe8c1acdbd45b181a8a53f4b0b4d7 12472236 php5.6_5.6.40.orig.tar.xz
 986d9ddfd334b327acefb693b03f21c26c69e37d 1444340 php5.6_5.6.40-109+ubuntu24.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 1369a51eee3995d7fbd1c5342e5cc917760e276d561595b6052b21ace2656d1c 12472236 php5.6_5.6.40.orig.tar.xz
 d961c37db95882f9cc18646a1675bccb8458cb35acd1372eb7141e88ce6e07e5 1444340 php5.6_5.6.40-109+ubuntu24.04.1+deb.sury.org+1.debian.tar.xz
Files:
 c7dde3afb16ce7b761abf2805125d372 12472236 php5.6_5.6.40.orig.tar.xz
 c9bc4cb3c3e3d0749f64814d9d4782f9 1444340 php5.6_5.6.40-109+ubuntu24.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr/VGRfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/xUlA//dnGGD8sAk8cvgetsskzFzkURHCFlDzX2IkDyjP+i5iT4tcXHtOBfbL7e
/hxbbth+eTzCCn2zAeCbaiWoarZXqfRAidWU9/FdcV3CMDfAu04pCQQWMhLXUfeL
7wOZy4SbVj9ciyJEcoLTAF2JsKA0HD85nR9wEsW5jZlpxosI4OwvdVwkxn24h9DG
h1yS/7+fOPgI3EKnFf7lSj994M1cVl4b+u9xslMjBgvVKmZ5UPJ3TsbKiv4luSbm
OPxPKBbxuZx4Az6cvDjhiNSwYDr+1OsyCy8tqmNZYFXI9ictFZmC/BeF3cKdeD5w
LHKLFLTWrOAY0h8Rx9SZy0p4Te2h4SWeC5zCQvMC85bkRhNC9UlD2rlQlIvq5Ied
KY5nEC80xzq4valW9xxnNz4MrMN5RoPlde8J0w83GHA0vSf1cfepTAKg9SqsUCwa
nxJ9dINloSTYWm4Hlp0YuHuXX/MvBbnWj/Pn+jdzNkqN+V5j2evrTz+5NFpdCvqg
MYnz7UXEEWD4Bk4TnqT2LCZL9XEmj/KzLsuKZ0PUFZTCk3KtNYvmylqLF2bMcrYF
bSGuFcin3OTH1b4s2T3cgzwnsLWj1SAo3Wg8B6r4DwMWmPEfMzNBkGAka7KaFv0X
qeWDT/QBey2F7gdQn/mEGL4rrx9ivDS5UTlzemO5cz9hdB0jj5Q=
=QMcv
-----END PGP SIGNATURE-----

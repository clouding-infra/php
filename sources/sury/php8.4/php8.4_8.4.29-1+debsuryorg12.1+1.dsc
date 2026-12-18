-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.4
Binary: libapache2-mod-php8.4, libphp8.4-embed, php8.4, php8.4-cgi, php8.4-cli, php8.4-dev, php8.4-fpm, php8.4-litespeed, php8.4-phpdbg, php8.4-xsl, php8.4-bcmath, php8.4-bz2, php8.4-common, php8.4-curl, php8.4-dba, php8.4-enchant, php8.4-gd, php8.4-gmp, php8.4-interbase, php8.4-intl, php8.4-ldap, php8.4-mbstring, php8.4-mysql, php8.4-odbc, php8.4-opcache, php8.4-pgsql, php8.4-readline, php8.4-snmp, php8.4-soap, php8.4-sqlite3, php8.4-sybase, php8.4-tidy, php8.4-xml, php8.4-zip
Architecture: any all
Version: 8.4.29-1+debsuryorg12.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.4
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.4
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libffi-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev (>= 50.1), libjpeg-dev | libjpeg62-dev, libldap2-dev, liblmdb-dev, libnss-myhostname [linux-any], libonig-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev (>= 10.0), libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev (>= 3.7.7), libssl-dev (>= 1.1.1), libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev (>= 2.9.4), libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, tzdata, unixodbc-dev, zlib1g-dev (>= 1.2.11)
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.4 deb httpd optional arch=any
 libphp8.4-embed deb php optional arch=any
 php8.4 deb php optional arch=all
 php8.4-bcmath deb php optional arch=any
 php8.4-bz2 deb php optional arch=any
 php8.4-cgi deb php optional arch=any
 php8.4-cli deb php optional arch=any
 php8.4-common deb php optional arch=any
 php8.4-curl deb php optional arch=any
 php8.4-dba deb php optional arch=any
 php8.4-dev deb php optional arch=any
 php8.4-enchant deb php optional arch=any
 php8.4-fpm deb php optional arch=any
 php8.4-gd deb php optional arch=any
 php8.4-gmp deb php optional arch=any
 php8.4-interbase deb php optional arch=any
 php8.4-intl deb php optional arch=any
 php8.4-ldap deb php optional arch=any
 php8.4-litespeed deb php optional arch=any
 php8.4-mbstring deb php optional arch=any
 php8.4-mysql deb php optional arch=any
 php8.4-odbc deb php optional arch=any
 php8.4-opcache deb php optional arch=any
 php8.4-pgsql deb php optional arch=any
 php8.4-phpdbg deb php optional arch=any
 php8.4-readline deb php optional arch=any
 php8.4-snmp deb php optional arch=any
 php8.4-soap deb php optional arch=any
 php8.4-sqlite3 deb php optional arch=any
 php8.4-sybase deb php optional arch=any
 php8.4-tidy deb php optional arch=any
 php8.4-xml deb php optional arch=any
 php8.4-xsl deb php optional arch=all
 php8.4-zip deb php optional arch=any
Checksums-Sha1:
 081cd0a54058ee4be531f0b3a1e5f54fb2de82ad 13983612 php8.4_8.4.29.orig.tar.xz
 b523febe1a0af73a2ade13339b912902b15d30b8 105684 php8.4_8.4.29-1+debsuryorg12.1+1.debian.tar.xz
Checksums-Sha256:
 f9b561a9990affaf48d0bec376a6b8c15c3324db0eac178b2a90a31bd285db47 13983612 php8.4_8.4.29.orig.tar.xz
 c773e6b5365f5c6f4d5de279d4536b192e895f6a4d4a8bb7bc051819e1069406 105684 php8.4_8.4.29-1+debsuryorg12.1+1.debian.tar.xz
Files:
 04f02e7661dc1c1300615bf68ccbd6ce 13983612 php8.4_8.4.29.orig.tar.xz
 e5b1b3b379783f78b1fd80d06040e424 105684 php8.4_8.4.29-1+debsuryorg12.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmshr0ZfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/wOsBAArXzu4PokP/nWlovg6YZ/TRGCq+ycWRlRqBH9upSRw0d2n/oCv7yOZeTI
NtTDz/+7HfrD0aXnAUlwqqQsIESKYLRIAmpeELvac1DfAiCvZpG+TH4K8dJHr+F8
1qKb/9TP9CveFyfsR1CA1IXCbdhSEAqbqSHPzZk1USBmV3UcZQ7+XH1TAPsudviU
GAiN8EiFzTZtiKEaySvHqsWyZKrRP42tOCFC0CNrOTjn5PVEYe5CWQBeOGEfhVLb
9BHGQpW5NdbLuRgEiZi3M87YBhK/V9EScfCRTp/LA27YYEy7jGBGt1VO7mtw3N+V
AFOY4Nfk1ru6IlTnyrEqXxwtag/hOVSlqgScOHk7vtnLDM8Dbso3F/ucXvoXiPfx
AdWECr5hl5OpU0NOW+CARc6WIWFIqpncfFZbUaFf4/efvJEzY/tOD9rmj/7P7Y7f
b1JrmHPkUSlV2dvmboZZlX9LGgORLCIouN4Fe4v1YscBYxA2KBEg/n/9Gv6QR/hY
CtHAqQ1gLyWdcaOn2IvEoshwrpvgV+sCuz8vet/8WxiU1dpKcPuyxioxHrCkgn6T
atLI2vix9QiwzrIMKM46nFIbYBbWORY+Gij+c4vTZrSCi+euL0EyYKoXnn/lr0ED
wrWRE5syi2jN2u3oTOVLzZpMk2CahOt0jFnCvkJpN98/XBqtzqo=
=R1Sb
-----END PGP SIGNATURE-----

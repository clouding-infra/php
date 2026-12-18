-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.4
Binary: libapache2-mod-php8.4, libphp8.4-embed, php8.4, php8.4-cgi, php8.4-cli, php8.4-dev, php8.4-fpm, php8.4-litespeed, php8.4-phpdbg, php8.4-xsl, php8.4-bcmath, php8.4-bz2, php8.4-common, php8.4-curl, php8.4-dba, php8.4-enchant, php8.4-gd, php8.4-gmp, php8.4-interbase, php8.4-intl, php8.4-ldap, php8.4-mbstring, php8.4-mysql, php8.4-odbc, php8.4-opcache, php8.4-pgsql, php8.4-readline, php8.4-snmp, php8.4-soap, php8.4-sqlite3, php8.4-sybase, php8.4-tidy, php8.4-xml, php8.4-zip
Architecture: any all
Version: 8.4.28-2+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.4
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.4
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev (>= 50.1), libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev (>= 10.0), libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev (>= 3.7.7), libssl-dev (>= 1.1.1), libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev (>= 2.9.4), libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev (>= 1.2.11)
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
 262effba1a53b6322537ec28cbfc7c4577bfd191 13911008 php8.4_8.4.28.orig.tar.xz
 6b3256681e0a9086432db8d31de71561025db89d 88216 php8.4_8.4.28-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 0c8ec360e5dd8154f270b2fd50cd44ecc824e6ee39c85f911312b80d4daecd72 13911008 php8.4_8.4.28.orig.tar.xz
 ecc5b52092e619a876ce1fb8e5c59681652adaccdb4cb52ceac28244a33cd1dc 88216 php8.4_8.4.28-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 68f33df7ec9e3f044ed6d1b41a2d9da7 13911008 php8.4_8.4.28.orig.tar.xz
 9ce22f911464062f43deca830c1de4b8 88216 php8.4_8.4.28-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr/VgdfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/xVIg/+MNHcO6SPmQLghkAZcihJpXj/WL8C/sS1EVCPL+3G+m80yWtZkIXj1CTU
fee1z+ZCRxKYhtzaV0/RiDG58CBYw+aghakaJ7kg+9Jh/eYTzRC33TBthDBWaQCj
zVO3K2O3PSJrwWPRMGG0Qsd+6O4B+JFpk3+R+53i/24Uvvq9NqbF7S5C9mrq4Bwa
YOXEJ7WguxbgoiHIEPoC4OovcIbcyWWaQGF6IhPoVmWxRHEHB5RorzN/4ogGUPQU
i5jcBUpJtMjcfDSiLYJnYp/hb1CCOxd4vMqrDcIKNSriID/zO2zo0aeuDzV5/i3f
Oafp7RS4FIBafzIjM7KQhdvgMKQNAlCauiOVY1bifW7REt9ezTgLf1NAeD/kve2/
IJQRLC0+oGACrKWTeaXsU2vccyj89f8xrdf7ODYkM8xkH39x8dOifNUESmtwnGMK
wrJaro0GoyJ6GUivnw7OBVpFhUW6dp0Qkxg8bLxAvfXQdOY+WSw12mDhosFxv7Km
nFlK/9QDJAKCiDuFQfilqOr6I33VatPerDUrUIpMqiI1XQZtbXgw/RvrNTiO7BkD
ANgA4wOWJTt/yNZb9g4Fm5U88HeVIHDeN/Pc/2ssD1pRwsQ023rS+oGU1FQSOW4Y
LAMZudWtCBDFVXxqVnaqFX+Yuf7OJwkgDJPg+dUSKUH7PDMz6Q8=
=Dz1t
-----END PGP SIGNATURE-----

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.3
Binary: libapache2-mod-php8.3, libphp8.3-embed, php8.3, php8.3-cgi, php8.3-cli, php8.3-dev, php8.3-fpm, php8.3-litespeed, php8.3-phpdbg, php8.3-xsl, php8.3-bcmath, php8.3-bz2, php8.3-common, php8.3-curl, php8.3-dba, php8.3-enchant, php8.3-gd, php8.3-gmp, php8.3-imap, php8.3-interbase, php8.3-intl, php8.3-ldap, php8.3-mbstring, php8.3-mysql, php8.3-odbc, php8.3-opcache, php8.3-pgsql, php8.3-pspell, php8.3-readline, php8.3-snmp, php8.3-soap, php8.3-sqlite3, php8.3-sybase, php8.3-tidy, php8.3-xml, php8.3-zip
Architecture: any all
Version: 8.3.37-2+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.3
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.3
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.3 deb httpd optional arch=any
 libphp8.3-embed deb php optional arch=any
 php8.3 deb php optional arch=all
 php8.3-bcmath deb php optional arch=any
 php8.3-bz2 deb php optional arch=any
 php8.3-cgi deb php optional arch=any
 php8.3-cli deb php optional arch=any
 php8.3-common deb php optional arch=any
 php8.3-curl deb php optional arch=any
 php8.3-dba deb php optional arch=any
 php8.3-dev deb php optional arch=any
 php8.3-enchant deb php optional arch=any
 php8.3-fpm deb php optional arch=any
 php8.3-gd deb php optional arch=any
 php8.3-gmp deb php optional arch=any
 php8.3-imap deb php optional arch=any
 php8.3-interbase deb php optional arch=any
 php8.3-intl deb php optional arch=any
 php8.3-ldap deb php optional arch=any
 php8.3-litespeed deb php optional arch=any
 php8.3-mbstring deb php optional arch=any
 php8.3-mysql deb php optional arch=any
 php8.3-odbc deb php optional arch=any
 php8.3-opcache deb php optional arch=any
 php8.3-pgsql deb php optional arch=any
 php8.3-phpdbg deb php optional arch=any
 php8.3-pspell deb php optional arch=any
 php8.3-readline deb php optional arch=any
 php8.3-snmp deb php optional arch=any
 php8.3-soap deb php optional arch=any
 php8.3-sqlite3 deb php optional arch=any
 php8.3-sybase deb php optional arch=any
 php8.3-tidy deb php optional arch=any
 php8.3-xml deb php optional arch=any
 php8.3-xsl deb php optional arch=all
 php8.3-zip deb php optional arch=any
Checksums-Sha1:
 9267ba647e796aae28765c73862ef3fdfd5142b8 12682796 php8.3_8.3.37.orig.tar.xz
 88ceb2a646540cfc175198ee1a95ac2e3ab9a661 90172 php8.3_8.3.37-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 0237af84478b7a7649d3964153f1b8653d622550b846f56d63062de683fb86bb 12682796 php8.3_8.3.37.orig.tar.xz
 9cc9589721ffc8165dcfd9165bb4869f27e254c9af5135eb23a70372f1f3f294 90172 php8.3_8.3.37-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 6aca3334fc66c51dd3d9aea5e9ea83a8 12682796 php8.3_8.3.37.orig.tar.xz
 0c3d543f2755c11586819092e408fe14 90172 php8.3_8.3.37-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr/VdtfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/z1cQ/9EkQmRw8IEB/3Mmd+mtXe+a9wjV9xS+pM8nejpZm7ZLUscOavpWDT3ZAL
eDD04XBd3M3h7PIrEKRXWGXgLnriVZAtSU+NDXkhrhXwJpRlgbles7ImdD4Q6fkz
aPdd1xT4Rm2cAPKe/UH72AQyL34Gq4ezfNyrsBpfALD8lP/1QWr/8LJs6na9Fn+F
SMIifcQayY+kXjCE4PCZ2o/uJ/bpB+TIthp7gA4C/vfNHSPSQLYY/7/iN8VLFkiS
fHEaN2ZkmCC0lsFwFU5uQqO9wavu6WDVCK3EC2kp8DjRr8Wfq/cdu70V5f+iwuoH
v9IjfPLUsWsEgavQaYHIpwq88SA1+TUUsB5huWB2ItvDVMaACWLqPZGwILFC5J+D
PchtoW5NAhrU6faVUftCtK8pM8maFEHsNhzyf7128BKXqlHaMvJiUVGdFy3vksD7
pd9Zq5TzzLrBdnaK4NRJQdPjrJ5aDp2BTfb8TIse6VTUzsKLxcZ9yu7DPR/N1YCP
9hnJQJLoN0uG1eK+YOMjcDGzUz7Q5RqvhINNbukh4sl9f7efCI0uihVTCPL1gc3d
XYhyeBUOkiHickoNvK9kn/hCNMhGXE4TW+JsJ7vTuk0LqCkMMeLtLzfyT3hQ4SEW
QWhKKxdP7hOfWZRGZNk2ij0N+zkacXgp7bsgBzwkkkxz6gZQCxc=
=PetW
-----END PGP SIGNATURE-----

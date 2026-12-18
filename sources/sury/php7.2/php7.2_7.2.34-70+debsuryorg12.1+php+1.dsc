-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php7.2
Binary: libapache2-mod-php7.2, libphp7.2-embed, php7.2, php7.2-cgi, php7.2-cli, php7.2-dev, php7.2-fpm, php7.2-litespeed, php7.2-phpdbg, php7.2-xsl, php7.2-bcmath, php7.2-bz2, php7.2-common, php7.2-curl, php7.2-dba, php7.2-enchant, php7.2-gd, php7.2-gmp, php7.2-imap, php7.2-interbase, php7.2-intl, php7.2-json, php7.2-ldap, php7.2-mbstring, php7.2-mysql, php7.2-odbc, php7.2-pgsql, php7.2-pspell, php7.2-readline, php7.2-recode, php7.2-snmp, php7.2-soap, php7.2-sqlite3, php7.2-sybase, php7.2-tidy, php7.2-xml, php7.2-xmlrpc, php7.2-zip, php7.2-opcache
Architecture: any all
Version: 7.2.34-70+debsuryorg12.1+php+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/7.2
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/7.2
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre3-dev (>= 2:8.35), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, librecode-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxmlrpc-epi-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php7.2 deb httpd optional arch=any
 libphp7.2-embed deb php optional arch=any
 php7.2 deb php optional arch=all
 php7.2-bcmath deb php optional arch=any
 php7.2-bz2 deb php optional arch=any
 php7.2-cgi deb php optional arch=any
 php7.2-cli deb php optional arch=any
 php7.2-common deb php optional arch=any
 php7.2-curl deb php optional arch=any
 php7.2-dba deb php optional arch=any
 php7.2-dev deb php optional arch=any
 php7.2-enchant deb php optional arch=any
 php7.2-fpm deb php optional arch=any
 php7.2-gd deb php optional arch=any
 php7.2-gmp deb php optional arch=any
 php7.2-imap deb php optional arch=any
 php7.2-interbase deb php optional arch=any
 php7.2-intl deb php optional arch=any
 php7.2-json deb php optional arch=any
 php7.2-ldap deb php optional arch=any
 php7.2-litespeed deb php optional arch=any
 php7.2-mbstring deb php optional arch=any
 php7.2-mysql deb php optional arch=any
 php7.2-odbc deb php optional arch=any
 php7.2-opcache deb php optional arch=any
 php7.2-pgsql deb php optional arch=any
 php7.2-phpdbg deb php optional arch=any
 php7.2-pspell deb php optional arch=any
 php7.2-readline deb php optional arch=any
 php7.2-recode deb php optional arch=any
 php7.2-snmp deb php optional arch=any
 php7.2-soap deb php optional arch=any
 php7.2-sqlite3 deb php optional arch=any
 php7.2-sybase deb php optional arch=any
 php7.2-tidy deb php optional arch=any
 php7.2-xml deb php optional arch=any
 php7.2-xmlrpc deb php optional arch=any
 php7.2-xsl deb php optional arch=all
 php7.2-zip deb php optional arch=any
Checksums-Sha1:
 3dfe7bbed49e53f6ff76ca0b8c9162f78b1cc679 12309432 php7.2_7.2.34.orig.tar.xz
 b43384016acbf2d8b67fb374139f0e88de4fcffc 306008 php7.2_7.2.34-70+debsuryorg12.1+php+1.debian.tar.xz
Checksums-Sha256:
 409e11bc6a2c18707dfc44bc61c820ddfd81e17481470f3405ee7822d8379903 12309432 php7.2_7.2.34.orig.tar.xz
 97b1204811a76d24f5b7242eb2ac86baf67735811a9cd915705deb8d776ffefe 306008 php7.2_7.2.34-70+debsuryorg12.1+php+1.debian.tar.xz
Files:
 adb64072b9b7e4634844a72512239a34 12309432 php7.2_7.2.34.orig.tar.xz
 4541893a284b65c7c8a1f7d69341b6f3 306008 php7.2_7.2.34-70+debsuryorg12.1+php+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr9w+FfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/xkahAAmvSHzNXZZ58uH1iRQvmpM3w4fdwS2I8pfHkvxmSyV/Kqb2p+vuFj8HtQ
AEQjkLWwSWzmhGKEoi+h4BpMkFDoXjI3BrzGEjMEkNccAQT887YU5UGQt0OOxvXS
t0xiWt/D2avQTGzAZ/wOmjZ/BevTlqFgdVd/pOvOG2BBKW/1w/lYZLsGnIz9X+F8
7h/mgXBDKVQfCOiA3tdMP0PPT38GG+sokyozA+2Z3nW+IppxKmsWMeUt1b3ywD6V
j/GBqoJhJxQOSA32riAkwnVWGCtDnyrKPI5ztjj6fxxuB9DsEhWKYKVFmhXBxTN4
CWFjW2AkG4Tw8DPCOI825/ZTG1FjtWXSUHF3+ofMiDoygt3UnfandFIlIcQf2aI4
KPlctInwixs9rkgoG4iWJDPAIev7/bi/Z/NDlB2rJljDa2qb4ERtBt7WJ/cidYF5
Ehc3ziDNVGDMgNS2x7Qmd9Xi7JyuJZm0l9p+BBd1e1ZuXXpLZQzEburH57IhdDpx
M0lsjOWIvQSibDPa3tlldBR4CvClXgSe0DelOscvoVm8gqrvFknQli7earjSE2+9
5K18/MmLrElrtk6ihz5SWBRVTJi4O8qCyGVfkIS9k+pFl5zoNRXCnYUOj3vqrl4U
H+tMYqWIOfLzn0RAn/doy4d22fhaUgcZXj2DQP2iP83iLk78hgc=
=Tnmq
-----END PGP SIGNATURE-----

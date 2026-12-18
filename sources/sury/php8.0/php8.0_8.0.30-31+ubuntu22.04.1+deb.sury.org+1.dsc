-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.0
Binary: libapache2-mod-php8.0, libphp8.0-embed, php8.0, php8.0-cgi, php8.0-cli, php8.0-dev, php8.0-fpm, php8.0-litespeed, php8.0-phpdbg, php8.0-xsl, php8.0-bcmath, php8.0-bz2, php8.0-common, php8.0-curl, php8.0-dba, php8.0-enchant, php8.0-gd, php8.0-gmp, php8.0-imap, php8.0-interbase, php8.0-intl, php8.0-ldap, php8.0-mbstring, php8.0-mysql, php8.0-odbc, php8.0-opcache, php8.0-pgsql, php8.0-pspell, php8.0-readline, php8.0-snmp, php8.0-soap, php8.0-sqlite3, php8.0-sybase, php8.0-tidy, php8.0-xml, php8.0-zip
Architecture: any all
Version: 1:8.0.30-31+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.0
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.0
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.0 deb httpd optional arch=any
 libphp8.0-embed deb php optional arch=any
 php8.0 deb php optional arch=all
 php8.0-bcmath deb php optional arch=any
 php8.0-bz2 deb php optional arch=any
 php8.0-cgi deb php optional arch=any
 php8.0-cli deb php optional arch=any
 php8.0-common deb php optional arch=any
 php8.0-curl deb php optional arch=any
 php8.0-dba deb php optional arch=any
 php8.0-dev deb php optional arch=any
 php8.0-enchant deb php optional arch=any
 php8.0-fpm deb php optional arch=any
 php8.0-gd deb php optional arch=any
 php8.0-gmp deb php optional arch=any
 php8.0-imap deb php optional arch=any
 php8.0-interbase deb php optional arch=any
 php8.0-intl deb php optional arch=any
 php8.0-ldap deb php optional arch=any
 php8.0-litespeed deb php optional arch=any
 php8.0-mbstring deb php optional arch=any
 php8.0-mysql deb php optional arch=any
 php8.0-odbc deb php optional arch=any
 php8.0-opcache deb php optional arch=any
 php8.0-pgsql deb php optional arch=any
 php8.0-phpdbg deb php optional arch=any
 php8.0-pspell deb php optional arch=any
 php8.0-readline deb php optional arch=any
 php8.0-snmp deb php optional arch=any
 php8.0-soap deb php optional arch=any
 php8.0-sqlite3 deb php optional arch=any
 php8.0-sybase deb php optional arch=any
 php8.0-tidy deb php optional arch=any
 php8.0-xml deb php optional arch=any
 php8.0-xsl deb php optional arch=all
 php8.0-zip deb php optional arch=any
Checksums-Sha1:
 f6d5137d6ce3e52b6d8a582e2990913f2807add4 10821076 php8.0_8.0.30.orig.tar.xz
 d541b409672e5ce3386869e4e79e58974fe1a697 833 php8.0_8.0.30.orig.tar.xz.asc
 5faf3f676a138df22240ab8cbd789092336daf10 258464 php8.0_8.0.30-31+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 216ab305737a5d392107112d618a755dc5df42058226f1670e9db90e77d777d9 10821076 php8.0_8.0.30.orig.tar.xz
 e344925525577dede041e33636c842b8a8b0b84b3e8f40535e3d25dfc8a1313a 833 php8.0_8.0.30.orig.tar.xz.asc
 439bae71fdeec5c743c6a5a3e97789e7b21f815060adfc36d2c12bb5c04878b4 258464 php8.0_8.0.30-31+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 453206c948d9504b91fcec30fcb59b75 10821076 php8.0_8.0.30.orig.tar.xz
 4970d7221879c2bdf4ffb9ef29571443 833 php8.0_8.0.30.orig.tar.xz.asc
 2ba21d3e632312e0c151b8171a6c9d83 258464 php8.0_8.0.30-31+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr/VV5fFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/wuMBAAna1cLtUWRPM4IJ1u06L2my78XrRNcs2WH0Noqi73lUjLPRN9Cw9S4z2/
R98X2ljwU30Wcb2MPo84sEDSsJOw7D21NMbEhO9DG7qYh4Y/XCOae6PzIr0kVjAO
EQvyT3QJBjN6IPi8atTy4rm4TdIlmKBaonQ98xM1dmGBbbEASaOPn1f+cMF6LuDO
X3RMxPIneRlZNgM3ZPrGSBB6w317B99WDTxbTqHUlbOOCF58brEw/A8aznqtJqnV
2REf5RwwLcuOIV0t4Z2J8JAcykPv/nP7YGe3mrorCqoAKYsq2toanQRS6gQ4yVB/
a/hpAkaZbq1HeJbvM9hBIB+FubwmHJWitsK76Z8ViMtjAW2QBZWXgoCONw0jTysC
4o/jQVu7Xuh3PGBD1Bj6wETeNOAnRXtXz/BTfw2APwVo9ykqvH1ww9M7ipX7ShxA
qKHqZkOcrhZRI9yS+FPUGhY7T2UgBKvEPQYr8DChWhR3saPImBPq6RS6j29UOu91
TbBSEiLrDbH8A6zQec2CbItr82hCr/HFwEm8uocqD83213oQsiC+NyXf3mOvqyDE
NVqkSO0wePKSrGeKUm1ITswjcMc5kmXgiTOA0hzeFsywpHVj6plpEqwQ9NscpogU
7raLm0GxgIn9iYswqGXGNBMriFm7/LkXkZRb9j2rcdTad9v/UaQ=
=gIN8
-----END PGP SIGNATURE-----

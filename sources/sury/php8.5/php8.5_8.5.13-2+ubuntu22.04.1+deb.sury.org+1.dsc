-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.5
Binary: libapache2-mod-php8.5, libphp8.5-embed, php8.5, php8.5-cgi, php8.5-cli, php8.5-dev, php8.5-fpm, php8.5-litespeed, php8.5-phpdbg, php8.5-xsl, php8.5-bcmath, php8.5-bz2, php8.5-common, php8.5-curl, php8.5-dba, php8.5-enchant, php8.5-gd, php8.5-gmp, php8.5-interbase, php8.5-intl, php8.5-ldap, php8.5-mbstring, php8.5-mysql, php8.5-odbc, php8.5-pgsql, php8.5-readline, php8.5-snmp, php8.5-soap, php8.5-sqlite3, php8.5-sybase, php8.5-tidy, php8.5-xml, php8.5-zip
Architecture: any all
Version: 8.5.13-2+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.5
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.5
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libcurl4-openssl-dev | libcurl-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev (>= 57.1), libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev (>= 10.0), libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev (>= 3.7.17), libssl-dev (>= 1.1.1), libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev (>= 2.9.4), libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev (>= 1.2.11)
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.5 deb httpd optional arch=any
 libphp8.5-embed deb php optional arch=any
 php8.5 deb php optional arch=all
 php8.5-bcmath deb php optional arch=any
 php8.5-bz2 deb php optional arch=any
 php8.5-cgi deb php optional arch=any
 php8.5-cli deb php optional arch=any
 php8.5-common deb php optional arch=any
 php8.5-curl deb php optional arch=any
 php8.5-dba deb php optional arch=any
 php8.5-dev deb php optional arch=any
 php8.5-enchant deb php optional arch=any
 php8.5-fpm deb php optional arch=any
 php8.5-gd deb php optional arch=any
 php8.5-gmp deb php optional arch=any
 php8.5-interbase deb php optional arch=any
 php8.5-intl deb php optional arch=any
 php8.5-ldap deb php optional arch=any
 php8.5-litespeed deb php optional arch=any
 php8.5-mbstring deb php optional arch=any
 php8.5-mysql deb php optional arch=any
 php8.5-odbc deb php optional arch=any
 php8.5-pgsql deb php optional arch=any
 php8.5-phpdbg deb php optional arch=any
 php8.5-readline deb php optional arch=any
 php8.5-snmp deb php optional arch=any
 php8.5-soap deb php optional arch=any
 php8.5-sqlite3 deb php optional arch=any
 php8.5-sybase deb php optional arch=any
 php8.5-tidy deb php optional arch=any
 php8.5-xml deb php optional arch=any
 php8.5-xsl deb php optional arch=all
 php8.5-zip deb php optional arch=any
Checksums-Sha1:
 3d46c8f7ad3480d448f631ccf1ddf0fd22fee096 14600508 php8.5_8.5.13.orig.tar.xz
 8f158f6ad3d41ae5ffbb59649db0cf9725f82305 81672 php8.5_8.5.13-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 607602acaf0c3061818e9916ec44a058e8b3d43959a83862b9cd3ec7bf5b785f 14600508 php8.5_8.5.13.orig.tar.xz
 26936fe2c25fe1b0fbfcdf557871c55219513034dc84a912a51e55b4203d3843 81672 php8.5_8.5.13-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 a80bc51557a9fcb2a64348047b16f844 14600508 php8.5_8.5.13.orig.tar.xz
 7c69bd91e5e5eb35923e32898c931c4a 81672 php8.5_8.5.13-2+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr/VjFfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/xvoRAAn80gLiEtUJDRfzIGTwSpsKAssQ/pQVUtpNGIJ/W2P/0a3NKmuNvoHaK0
jtpKj2R7tM5zVL/ZOqVbhd9BPnF4POU+pBQS2kxZBrTjcwo555d7bkdajCBDE3Bi
GTPtcgNLy4BG8eom31WFPRtYd52v55wbixnNVE8oz9Cn8GOWQKu+L5ML5Hqii1vf
47KkasvJTsGbBfz7hq/vNfA37dWhl548onIMCSjP6ql6iSwDzFsPaNh6JjUq3Fck
pUE/Nk2ShVmlhxdvDpHts8oeXO3il3pJXpGp/oyBL7R+iUkpga94Q/N24mCeB9xz
gZoh9Rq4bGjndWUFaT1JpmUNFdfTt0NiRn7fE+wkC5vXYxgQDV/ltEkoJaBhnIW7
M5/KKpCpqyzLEL8gPweqmHChaCsQRi6v6Nk8Je9Rrccd0qrBdL10uZbc9SWzchCq
R/10jTzFKolM+TXmGOJXTf2XUqjuQc/CX5s8oUYEyBjVirNLcVa2fas6bYQa57q7
tc7TFRQ1FYFYKft6juM8DDsANP1QuxAjiZCe0kYlRscsAQlvv68GNIKlDPsmilPA
id7zP9PRunZ/7f8IjJS1TkDhMDNrLvFTIr6+QCOogPfl1ZyzPQPlAK6pxBY+zmOt
GhBbIxQgQgW7bEu8iBj2shv8r2z/nlQqEuh+bRUnp8tRxEyReN0=
=sa8s
-----END PGP SIGNATURE-----

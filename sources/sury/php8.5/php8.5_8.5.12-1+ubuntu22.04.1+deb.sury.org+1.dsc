-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.5
Binary: libapache2-mod-php8.5, libphp8.5-embed, php8.5, php8.5-bcmath, php8.5-bz2, php8.5-cgi, php8.5-cli, php8.5-common, php8.5-curl, php8.5-dba, php8.5-dev, php8.5-enchant, php8.5-fpm, php8.5-gd, php8.5-gmp, php8.5-interbase, php8.5-intl, php8.5-ldap, php8.5-litespeed, php8.5-mbstring, php8.5-mysql, php8.5-odbc, php8.5-pgsql, php8.5-phpdbg, php8.5-readline, php8.5-snmp, php8.5-soap, php8.5-sqlite3, php8.5-sybase, php8.5-tidy, php8.5-xml, php8.5-xsl, php8.5-zip
Architecture: any all
Version: 8.5.12-1+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.5
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.5
Testsuite: autopkgtest
Testsuite-Triggers: apache2, wget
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
 8b109435683351da5c2486ceb21d2311c3892244 14554312 php8.5_8.5.12.orig.tar.xz
 c04e77e396d898eb1db48977cf29bec215527b86 74192 php8.5_8.5.12-1+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 08bc2eba2a588654ade1357174aa646b761556c862dda0678345ee29ed481209 14554312 php8.5_8.5.12.orig.tar.xz
 97f227b76d6ac29ca05f492deb61e2e265568a0bb34782b2cee4655479683877 74192 php8.5_8.5.12-1+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 0e61535c499c8d4f50a434238d216e5c 14554312 php8.5_8.5.12.orig.tar.xz
 74971a39a12ecfab13b2ba61efef76fc 74192 php8.5_8.5.12-1+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKSBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmrYzhlfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/wXDQ/2KcBm6uOVoTiHb48VccR+uvNhwkREJpRazl9hMPhLiP8fuQQ+PPi3HE0m
9ZQQrFLJbDnO0aPYPumxY0UBntq4eRY1fMLDg9ldE8DyjKLWZbGTDVdcbaPcP2Mi
vhHhbapHE9FA2jTtpq21POLbgkDlmmx7RlBmOaV0FLyTE3Hc/dOBXF+RuzIAYPsL
edoWNuElg/oCtO9PYQvCPa9fwgdUjlKgYwPivtdxfjgkE0N19V0EP4MUJ+1pNoyF
N9b7sJUyOTFAEDOSbNh3wcnyQc+2FKtOZGRzgZmtJwpWVC3+5p4kQE1GbhnKrOFw
aOEqySV2Jhw4tppZP9xYgFaruso8rsftHYFp0yudl2tV4R6flo8dtDgQ3Bs+lpVW
YyAOrjU0IYGGEMA3tGo7I7Ny5mzpbhK7o7NLH0AD50SLwJwC19x1BT8GWCjmJwrf
xRvAN5Qp7a2jzPVgdalfRsaTaZfE1HQskLYsDWC8H3dNL/kvyuyTZDjk/zpGAdzj
aJ5nR6BI8jaYOxiidFJvrGshfOwjd29MQZPaQEzD25wGH7G5PRXkxn/HSVLGUg1z
RXVlpGTPFwZRrKoA6/ApdFEMFU0pvv0rtJbnSPEc0A3/CyvqU+ZkTOwtp0FLIaOK
cV6k9dlrFLCU+1wPLhKw4FaX3dYrQZj1Lk+S5ri59Un0md9JlA==
=1Nhl
-----END PGP SIGNATURE-----

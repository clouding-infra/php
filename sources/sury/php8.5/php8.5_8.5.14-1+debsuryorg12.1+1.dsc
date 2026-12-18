-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.5
Binary: libapache2-mod-php8.5, libphp8.5-embed, php8.5, php8.5-cgi, php8.5-cli, php8.5-dev, php8.5-fpm, php8.5-litespeed, php8.5-phpdbg, php8.5-xsl, php8.5-bcmath, php8.5-bz2, php8.5-common, php8.5-curl, php8.5-dba, php8.5-enchant, php8.5-gd, php8.5-gmp, php8.5-interbase, php8.5-intl, php8.5-ldap, php8.5-mbstring, php8.5-mysql, php8.5-odbc, php8.5-pgsql, php8.5-readline, php8.5-snmp, php8.5-soap, php8.5-sqlite3, php8.5-sybase, php8.5-tidy, php8.5-xml, php8.5-zip
Architecture: any all
Version: 8.5.14-1+debsuryorg12.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.5
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.5
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libcurl4-openssl-dev | libcurl-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libffi-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev (>= 57.1), libjpeg-dev | libjpeg62-dev, libldap2-dev, liblmdb-dev, libnss-myhostname [linux-any], libonig-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev (>= 10.0), libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev (>= 3.7.17), libssl-dev (>= 1.1.1), libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev (>= 2.9.4), libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, tzdata, unixodbc-dev, zlib1g-dev (>= 1.2.11)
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
 035863eea9a9be87fa97500119b1e0e3a041d0e9 14680344 php8.5_8.5.14.orig.tar.xz
 c40798af102797a0290864e2abf6a55b88190f49 99972 php8.5_8.5.14-1+debsuryorg12.1+1.debian.tar.xz
Checksums-Sha256:
 1aa2b57cb65747377cb76c54c21780b6fb5b1906af431f8e2812e5ab3435e17e 14680344 php8.5_8.5.14.orig.tar.xz
 6b42f559dfadc9e702054024382d4db6721d9f86260b278a4344a5e32eaea67e 99972 php8.5_8.5.14-1+debsuryorg12.1+1.debian.tar.xz
Files:
 110781afd75b74098e5311dc9e608a1f 14680344 php8.5_8.5.14.orig.tar.xz
 acdf5324af89b11b57f78445e8f0484e 99972 php8.5_8.5.14-1+debsuryorg12.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmsiJulfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/yDpRAAtfvtEm7tsXv+fYtdJLQL72Cu5KCIt5nA/G3MFnqnwOybktGnzr3C2H+B
+5V4L/U/W2IVXX+wC2UlmpV2fTXjHUlYZ9LsKLOXaWS+DfxTpqRVfnJ0DB7WXL/O
3Dd+r26vc5XeK2uRPskVjSKKn7kQXh2wClfTMidSGfm6uVM8QzZHb/T16emWBtVk
cNKwY+attcFM4AKD7RH+XgTn1pQOATCDyvaHnmlKqaoBYUVgiGbGnDCOcNiF8Ss8
Q4TO1csHcYDgEFGa6Ig5rLHvyKQjE3IdKqLttwO75jd2hH2Ffr31U6Rb9thqbCEG
AYoQ6gCDcg6udckDfNucXgpL9y7Cbnb0uA1pLnD7EaUEL8xj6qquguMYvY/ywEDb
mybk/EfO2A4xx1LCHMCuLJJw86Zs4fhq68Mf9pLatecCJRTGP/1UX7/zVZrGjRlm
piFcCnsyHJSXZY31wefA7og7hHQL4OuGiC3ktt9AM1qMP+YdxYbvlgyUroR0+Y9F
xdSdIJ9u90yEcA4dXrk3qqPXy2HWdRBkKGfwBozs7z9eJusyd+lkEpQToBZY/Tfm
4Vv0sYBm5frTJtdfPoWYbZN3/RCkKt2/xdhcA5S2azpADhaXPu3MhcMtAQLU053+
fFQmj52kKyQEbmSV+OeNUKE7SjBBzsDW5lQPHe32HveMBU2lqhc=
=wGor
-----END PGP SIGNATURE-----

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.2
Binary: libapache2-mod-php8.2, libphp8.2-embed, php8.2, php8.2-cgi, php8.2-cli, php8.2-dev, php8.2-fpm, php8.2-litespeed, php8.2-phpdbg, php8.2-xsl, php8.2-bcmath, php8.2-bz2, php8.2-common, php8.2-curl, php8.2-dba, php8.2-enchant, php8.2-gd, php8.2-gmp, php8.2-imap, php8.2-interbase, php8.2-intl, php8.2-ldap, php8.2-mbstring, php8.2-mysql, php8.2-odbc, php8.2-opcache, php8.2-pgsql, php8.2-pspell, php8.2-readline, php8.2-snmp, php8.2-soap, php8.2-sqlite3, php8.2-sybase, php8.2-tidy, php8.2-xml, php8.2-zip
Architecture: any all
Version: 8.2.37-1+debsuryorg12.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.2
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.2
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libffi-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.2 deb httpd optional arch=any
 libphp8.2-embed deb php optional arch=any
 php8.2 deb php optional arch=all
 php8.2-bcmath deb php optional arch=any
 php8.2-bz2 deb php optional arch=any
 php8.2-cgi deb php optional arch=any
 php8.2-cli deb php optional arch=any
 php8.2-common deb php optional arch=any
 php8.2-curl deb php optional arch=any
 php8.2-dba deb php optional arch=any
 php8.2-dev deb php optional arch=any
 php8.2-enchant deb php optional arch=any
 php8.2-fpm deb php optional arch=any
 php8.2-gd deb php optional arch=any
 php8.2-gmp deb php optional arch=any
 php8.2-imap deb php optional arch=any
 php8.2-interbase deb php optional arch=any
 php8.2-intl deb php optional arch=any
 php8.2-ldap deb php optional arch=any
 php8.2-litespeed deb php optional arch=any
 php8.2-mbstring deb php optional arch=any
 php8.2-mysql deb php optional arch=any
 php8.2-odbc deb php optional arch=any
 php8.2-opcache deb php optional arch=any
 php8.2-pgsql deb php optional arch=any
 php8.2-phpdbg deb php optional arch=any
 php8.2-pspell deb php optional arch=any
 php8.2-readline deb php optional arch=any
 php8.2-snmp deb php optional arch=any
 php8.2-soap deb php optional arch=any
 php8.2-sqlite3 deb php optional arch=any
 php8.2-sybase deb php optional arch=any
 php8.2-tidy deb php optional arch=any
 php8.2-xml deb php optional arch=any
 php8.2-xsl deb php optional arch=all
 php8.2-zip deb php optional arch=any
Checksums-Sha1:
 ff30edcfad612173bf32d1715611accbbed80c1e 12255200 php8.2_8.2.37.orig.tar.xz
 3728ed88c31f509a5a5a83c1641df30ac6223c13 92368 php8.2_8.2.37-1+debsuryorg12.1+1.debian.tar.xz
Checksums-Sha256:
 aa378de49f461ec66f17e9f6ed6df755452744680fad67275df60e70b40c4263 12255200 php8.2_8.2.37.orig.tar.xz
 172257793e113c393c0ff15ec34a10f92a77c168c24ae3a3e28b562d127b151c 92368 php8.2_8.2.37-1+debsuryorg12.1+1.debian.tar.xz
Files:
 11a952924f02436ff542c511be66db02 12255200 php8.2_8.2.37.orig.tar.xz
 ff5d2dc3e47406294594f16f5d679d05 92368 php8.2_8.2.37-1+debsuryorg12.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmsj8zNfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/y0UxAAytxPmnBItILKW43T++pPpBDfR8H22jss1fw8uYxFf9nJL9wzvD+Tyktz
Iz5Ay/ALvLsbv4yJyRZJc/JJeE/p+oXM5G1Fet5SpmdGLuK99GWBF/DkH3+rpKri
0UiJJqFIOx25Lr1N7NW82C8qYs+PjQBlw2qTP7+nNJi4FpEFLScgOwIKpPsdPDMn
8KJ6O6/Y5/UAYusN8vsrWvUTULIIdMiIYIBVT9NHL9Zc6416S9o67B09INR+SLFn
/LwpRqFJ0DMVlodR6v82w0TUWmiOMo0TeZ/vSxBy+Fni4lzLXkddFcJeMW1bcJQG
g/mfAOYhyKHIWX+LoifFhLBpiay+8CHXhqTPy6I26itwclkP0qUK3uLcAxILcpiu
FhsKxF0QZ7eBtoL3gRGsjcWB/3if0oP0Huwf37vTpgdNDbXLWOga5xmA/16mR0VN
iijBtwMcxwUVbuu3HKBkq/WBMTOwrj8d1VIiLjzxHYs3bPJYVDZXDIWXnGwqgU0X
xOIkNTe2MAyUNhBIBB3/NlDlXsc99LlIGC1GCXG5Xny+JUDpxcdhxJBm/96jKu3O
NYfE2Ui7fYFzlB2MUrrZUsxeuGfIWUvShCOoq363iu9BZT8XVVYkvtpGzSLE4J5H
LeJ1U+pgPywpNz5LNSvOYzL13s1GLREzXOkDKPAv9+i9cERFz1k=
=qN2F
-----END PGP SIGNATURE-----

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php7.2
Binary: libapache2-mod-php7.2, libphp7.2-embed, php7.2, php7.2-cgi, php7.2-cli, php7.2-dev, php7.2-fpm, php7.2-litespeed, php7.2-phpdbg, php7.2-xsl, php7.2-bcmath, php7.2-bz2, php7.2-common, php7.2-curl, php7.2-dba, php7.2-enchant, php7.2-gd, php7.2-gmp, php7.2-imap, php7.2-interbase, php7.2-intl, php7.2-json, php7.2-ldap, php7.2-mbstring, php7.2-mysql, php7.2-odbc, php7.2-pgsql, php7.2-pspell, php7.2-readline, php7.2-recode, php7.2-snmp, php7.2-soap, php7.2-sqlite3, php7.2-sybase, php7.2-tidy, php7.2-xml, php7.2-xmlrpc, php7.2-zip, php7.2-opcache
Architecture: any all
Version: 7.2.34-76+debsuryorg12.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/7.2
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/7.2
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre3-dev (>= 2:8.35), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, librecode-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev, libxmlrpc-epi-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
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
 98effcc1cde1421be80bcca8cf8c94576e8bd349 368324 php7.2_7.2.34-76+debsuryorg12.1+1.debian.tar.xz
Checksums-Sha256:
 409e11bc6a2c18707dfc44bc61c820ddfd81e17481470f3405ee7822d8379903 12309432 php7.2_7.2.34.orig.tar.xz
 d76f44180a10a889383a8d70a9959d71a95e231f73712f35a24d9a0d005789ad 368324 php7.2_7.2.34-76+debsuryorg12.1+1.debian.tar.xz
Files:
 adb64072b9b7e4634844a72512239a34 12309432 php7.2_7.2.34.orig.tar.xz
 94084585430ffe9cba9d3f41ef2bd4d2 368324 php7.2_7.2.34-76+debsuryorg12.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmshm99fFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/xf9BAAx8gECxmLhZQBZBCPKuXKP3CJZfMJimTzVanKHJ/b/302/EMhJBrFWHHK
YgaieLVVRUmcVo35IWoNZimaleBG1eX/Vgz4AzTZQnpO8qSfp8hH1YbYkEEgZSCj
WUeAQw7In6Eh4+LuQlPIWCiIvaZkFmr1bef4q8YnfEdj9tPFZP8eA7CwhNnSip2a
IXbtwvU/7XJka6tJtzyJPARhFhWt5u4S8sl51k6vOrB1waeI7qsKOiscnR4XL2lJ
BYv12aWlcHR93jeU3iROopij+vMmE9HlnYXxoCAQQ/RO5viyWk4apk5ygykpJL7Y
PKb++9GrqvKjMAFo+OU3P+N4Y3SvXDUvRSfAYYPwOrCuKU+0FDZrsRg+eohpAYoA
SePVHe+a9gpXdvS8Ixun23Yq+V2num2EC+SoXu/SHHitdzqV8qrmCDhEGE4tdvuh
UUfOOU4Gh4SeBjicZKwM/Cf3n96nogdllN3SQgRRYp+9NCCOlRJExUb/fdisTo3c
eCk1sfr42gExmvLwsCIy12SpKKKmPGXsSBIOwdU4NMhovAfSKKyynDn7FTde3Q8P
miwOFSnJaoKfPXAi3/GSH/PeK5GthUXtEeRwfvva66bqoaZpzhr4x4j3hGM3uKLe
aSIyfxtZTI97/N/62g92cPJjn/JkJXIbdzXZg8NsgWBkV7kpgLo=
=3Ldw
-----END PGP SIGNATURE-----

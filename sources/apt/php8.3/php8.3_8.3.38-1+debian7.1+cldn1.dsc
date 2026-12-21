Format: 3.0 (quilt)
Source: php8.3
Binary: libapache2-mod-php8.3, libphp8.3-embed, php8.3, php8.3-cgi, php8.3-cli, php8.3-dev, php8.3-fpm, php8.3-litespeed, php8.3-phpdbg, php8.3-xsl, php8.3-bcmath, php8.3-bz2, php8.3-common, php8.3-curl, php8.3-dba, php8.3-enchant, php8.3-gd, php8.3-gmp, php8.3-imap, php8.3-interbase, php8.3-intl, php8.3-ldap, php8.3-mbstring, php8.3-mysql, php8.3-odbc, php8.3-opcache, php8.3-pgsql, php8.3-pspell, php8.3-readline, php8.3-snmp, php8.3-soap, php8.3-sqlite3, php8.3-sybase, php8.3-tidy, php8.3-xml, php8.3-zip
Architecture: any all
Version: 8.3.38-1+debian7.1+cldn1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.3
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.3
Build-Depends: debhelper (>= 9), dpkg-dev (>= 1.16.1~), apache2-prefork-dev, autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, php-cldn-curl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libjpeg-dev, libpng-dev, libxpm-dev, libglib2.0-dev, libgmp3-dev, php-cldn-icu-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libtidy-dev, libtool (>= 2.2), libwebp-dev, libwrap0-dev, php-cldn-libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all, netbase, netcat-openbsd, php-common, re2c, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List: 
 libapache2-mod-php8.3 deb httpd optional
 libphp8.3-embed deb php optional
 php8.3 deb php optional
 php8.3-bcmath deb php optional
 php8.3-bz2 deb php optional
 php8.3-cgi deb php optional
 php8.3-cli deb php optional
 php8.3-common deb php optional
 php8.3-curl deb php optional
 php8.3-dba deb php optional
 php8.3-dev deb php optional
 php8.3-enchant deb php optional
 php8.3-fpm deb php optional
 php8.3-gd deb php optional
 php8.3-gmp deb php optional
 php8.3-imap deb php optional
 php8.3-interbase deb php optional
 php8.3-intl deb php optional
 php8.3-ldap deb php optional
 php8.3-litespeed deb php optional
 php8.3-mbstring deb php optional
 php8.3-mysql deb php optional
 php8.3-odbc deb php optional
 php8.3-opcache deb php optional
 php8.3-pgsql deb php optional
 php8.3-phpdbg deb php optional
 php8.3-pspell deb php optional
 php8.3-readline deb php optional
 php8.3-snmp deb php optional
 php8.3-soap deb php optional
 php8.3-sqlite3 deb php optional
 php8.3-sybase deb php optional
 php8.3-tidy deb php optional
 php8.3-xml deb php optional
 php8.3-xsl deb php optional
 php8.3-zip deb php optional
Checksums-Sha1: 
 8aa6e8eb74dad5efbf6502aa9692d3d9218fc9cc 12701908 php8.3_8.3.38.orig.tar.xz
 5f4d75899380147cfc7795eaab988f2956191de4 110546 php8.3_8.3.38-1+debian7.1+cldn1.debian.tar.gz
Checksums-Sha256: 
 c66ae4a604629c44af9a702a60961053cbc989c3b1796c5d8f525a5a8f0ea415 12701908 php8.3_8.3.38.orig.tar.xz
 fa5236995285fa4b78af12358e1dd09eccd76e78be6e93fc100215880886fc0d 110546 php8.3_8.3.38-1+debian7.1+cldn1.debian.tar.gz
Files: 
 ef2eb48a5d4c43e8b5d84d585ed6f4f4 12701908 php8.3_8.3.38.orig.tar.xz
 b15b0cd2f01a5bb924d3d78dbe08a627 110546 php8.3_8.3.38-1+debian7.1+cldn1.debian.tar.gz

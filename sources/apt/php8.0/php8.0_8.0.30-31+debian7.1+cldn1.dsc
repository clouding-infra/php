Format: 3.0 (quilt)
Source: php8.0
Binary: libapache2-mod-php8.0, libphp8.0-embed, php8.0, php8.0-cgi, php8.0-cli, php8.0-dev, php8.0-fpm, php8.0-litespeed, php8.0-phpdbg, php8.0-xsl, php8.0-bcmath, php8.0-bz2, php8.0-common, php8.0-curl, php8.0-dba, php8.0-enchant, php8.0-gd, php8.0-gmp, php8.0-imap, php8.0-interbase, php8.0-intl, php8.0-ldap, php8.0-mbstring, php8.0-mysql, php8.0-odbc, php8.0-opcache, php8.0-pgsql, php8.0-pspell, php8.0-readline, php8.0-snmp, php8.0-soap, php8.0-sqlite3, php8.0-sybase, php8.0-tidy, php8.0-xml, php8.0-zip
Architecture: any all
Version: 1:8.0.30-31+debian7.1+cldn1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.0
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.0
Build-Depends: debhelper (>= 9), dpkg-dev (>= 1.16.1~), apache2-prefork-dev, autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, php-cldn-curl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libjpeg-dev, libpng-dev, libxpm-dev, libglib2.0-dev, libgmp3-dev, php-cldn-icu-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libtidy-dev, libtool (>= 2.2), libwebp-dev, libwrap0-dev, php-cldn-libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List: 
 libapache2-mod-php8.0 deb httpd optional
 libphp8.0-embed deb php optional
 php8.0 deb php optional
 php8.0-bcmath deb php optional
 php8.0-bz2 deb php optional
 php8.0-cgi deb php optional
 php8.0-cli deb php optional
 php8.0-common deb php optional
 php8.0-curl deb php optional
 php8.0-dba deb php optional
 php8.0-dev deb php optional
 php8.0-enchant deb php optional
 php8.0-fpm deb php optional
 php8.0-gd deb php optional
 php8.0-gmp deb php optional
 php8.0-imap deb php optional
 php8.0-interbase deb php optional
 php8.0-intl deb php optional
 php8.0-ldap deb php optional
 php8.0-litespeed deb php optional
 php8.0-mbstring deb php optional
 php8.0-mysql deb php optional
 php8.0-odbc deb php optional
 php8.0-opcache deb php optional
 php8.0-pgsql deb php optional
 php8.0-phpdbg deb php optional
 php8.0-pspell deb php optional
 php8.0-readline deb php optional
 php8.0-snmp deb php optional
 php8.0-soap deb php optional
 php8.0-sqlite3 deb php optional
 php8.0-sybase deb php optional
 php8.0-tidy deb php optional
 php8.0-xml deb php optional
 php8.0-xsl deb php optional
 php8.0-zip deb php optional
Checksums-Sha1: 
 f6d5137d6ce3e52b6d8a582e2990913f2807add4 10821076 php8.0_8.0.30.orig.tar.xz
 4fdd8e25d1ed3e6b46500435f61e705be6eb8c75 356929 php8.0_8.0.30-31+debian7.1+cldn1.debian.tar.gz
Checksums-Sha256: 
 216ab305737a5d392107112d618a755dc5df42058226f1670e9db90e77d777d9 10821076 php8.0_8.0.30.orig.tar.xz
 8b38280b0c527f717943e8f833ab4d2ace013096eddbda96f9ac48e8d05495af 356929 php8.0_8.0.30-31+debian7.1+cldn1.debian.tar.gz
Files: 
 453206c948d9504b91fcec30fcb59b75 10821076 php8.0_8.0.30.orig.tar.xz
 5cbc504d7bfe49768664ee967dbdafcf 356929 php8.0_8.0.30-31+debian7.1+cldn1.debian.tar.gz

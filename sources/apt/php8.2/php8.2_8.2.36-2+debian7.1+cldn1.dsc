Format: 3.0 (quilt)
Source: php8.2
Binary: libapache2-mod-php8.2, libphp8.2-embed, php8.2, php8.2-cgi, php8.2-cli, php8.2-dev, php8.2-fpm, php8.2-litespeed, php8.2-phpdbg, php8.2-xsl, php8.2-bcmath, php8.2-bz2, php8.2-common, php8.2-curl, php8.2-dba, php8.2-enchant, php8.2-gd, php8.2-gmp, php8.2-imap, php8.2-interbase, php8.2-intl, php8.2-ldap, php8.2-mbstring, php8.2-mysql, php8.2-odbc, php8.2-opcache, php8.2-pgsql, php8.2-pspell, php8.2-readline, php8.2-snmp, php8.2-soap, php8.2-sqlite3, php8.2-sybase, php8.2-tidy, php8.2-xml, php8.2-zip
Architecture: any all
Version: 8.2.36-2+debian7.1+cldn1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.2
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.2
Build-Depends: debhelper (>= 9), dpkg-dev (>= 1.16.1~), apache2-prefork-dev, autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, php-cldn-curl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libjpeg-dev, libpng-dev, libxpm-dev, libglib2.0-dev, libgmp3-dev, php-cldn-icu-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libtidy-dev, libtool (>= 2.2), libwebp-dev, libwrap0-dev, php-cldn-libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List: 
 libapache2-mod-php8.2 deb httpd optional
 libphp8.2-embed deb php optional
 php8.2 deb php optional
 php8.2-bcmath deb php optional
 php8.2-bz2 deb php optional
 php8.2-cgi deb php optional
 php8.2-cli deb php optional
 php8.2-common deb php optional
 php8.2-curl deb php optional
 php8.2-dba deb php optional
 php8.2-dev deb php optional
 php8.2-enchant deb php optional
 php8.2-fpm deb php optional
 php8.2-gd deb php optional
 php8.2-gmp deb php optional
 php8.2-imap deb php optional
 php8.2-interbase deb php optional
 php8.2-intl deb php optional
 php8.2-ldap deb php optional
 php8.2-litespeed deb php optional
 php8.2-mbstring deb php optional
 php8.2-mysql deb php optional
 php8.2-odbc deb php optional
 php8.2-opcache deb php optional
 php8.2-pgsql deb php optional
 php8.2-phpdbg deb php optional
 php8.2-pspell deb php optional
 php8.2-readline deb php optional
 php8.2-snmp deb php optional
 php8.2-soap deb php optional
 php8.2-sqlite3 deb php optional
 php8.2-sybase deb php optional
 php8.2-tidy deb php optional
 php8.2-xml deb php optional
 php8.2-xsl deb php optional
 php8.2-zip deb php optional
Checksums-Sha1: 
 d22d34080c631d08a291c8e0adc6cbcdac2da33e 12229968 php8.2_8.2.36.orig.tar.xz
 4c0ca2d27caba434f1f773fd14719866f01238a7 109946 php8.2_8.2.36-2+debian7.1+cldn1.debian.tar.gz
Checksums-Sha256: 
 df50a00d2b453096608bf2bd98a9fab9a3df8678a77b93011b65c3cfe9a018fa 12229968 php8.2_8.2.36.orig.tar.xz
 39377c00093c5fff207f824a990ba8512c0543568ff56bcc724ae350635192cd 109946 php8.2_8.2.36-2+debian7.1+cldn1.debian.tar.gz
Files: 
 93d9cae76e6311dd6e3fb8e41fdcb6af 12229968 php8.2_8.2.36.orig.tar.xz
 5078c969f054461583388eb8db75d694 109946 php8.2_8.2.36-2+debian7.1+cldn1.debian.tar.gz

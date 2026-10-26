Format: 3.0 (quilt)
Source: php7.3
Binary: libapache2-mod-php7.3, libphp7.3-embed, php7.3, php7.3-bcmath, php7.3-bz2, php7.3-cgi, php7.3-cli, php7.3-common, php7.3-curl, php7.3-dba, php7.3-dev, php7.3-enchant, php7.3-fpm, php7.3-gd, php7.3-gmp, php7.3-imap, php7.3-interbase, php7.3-intl, php7.3-json, php7.3-ldap, php7.3-litespeed, php7.3-mbstring, php7.3-mysql, php7.3-odbc, php7.3-opcache, php7.3-pgsql, php7.3-phpdbg, php7.3-pspell, php7.3-readline, php7.3-recode, php7.3-snmp, php7.3-soap, php7.3-sqlite3, php7.3-sybase, php7.3-tidy, php7.3-xml, php7.3-xmlrpc, php7.3-xsl, php7.3-zip
Architecture: any all
Version: 7.3.33-35+debian7.1+cldn1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/7.3
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/7.3
Build-Depends: debhelper (>= 9), dpkg-dev (>= 1.16.1~), apache2-prefork-dev, autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libjpeg-dev, libpng-dev, libxpm-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpq-dev, libpspell-dev, libqdbm-dev, librecode-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libtidy-dev, libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxmlrpc-epi-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List: 
 libapache2-mod-php7.3 deb httpd optional
 libphp7.3-embed deb php optional
 php7.3 deb php optional
 php7.3-bcmath deb php optional
 php7.3-bz2 deb php optional
 php7.3-cgi deb php optional
 php7.3-cli deb php optional
 php7.3-common deb php optional
 php7.3-curl deb php optional
 php7.3-dba deb php optional
 php7.3-dev deb php optional
 php7.3-enchant deb php optional
 php7.3-fpm deb php optional
 php7.3-gd deb php optional
 php7.3-gmp deb php optional
 php7.3-imap deb php optional
 php7.3-interbase deb php optional
 php7.3-intl deb php optional
 php7.3-json deb php optional
 php7.3-ldap deb php optional
 php7.3-litespeed deb php optional
 php7.3-mbstring deb php optional
 php7.3-mysql deb php optional
 php7.3-odbc deb php optional
 php7.3-opcache deb php optional
 php7.3-pgsql deb php optional
 php7.3-phpdbg deb php optional
 php7.3-pspell deb php optional
 php7.3-readline deb php optional
 php7.3-recode deb php optional
 php7.3-snmp deb php optional
 php7.3-soap deb php optional
 php7.3-sqlite3 deb php optional
 php7.3-sybase deb php optional
 php7.3-tidy deb php optional
 php7.3-xml deb php optional
 php7.3-xmlrpc deb php optional
 php7.3-xsl deb php optional
 php7.3-zip deb php optional
Checksums-Sha1: 
 d28e7e4bcfd2b4d344dde373064865fc63d7dbca 12143820 php7.3_7.3.33.orig.tar.xz
 e5430b955c369c9b3bd4be4151ffafe3562f1190 192742 php7.3_7.3.33-35+debian7.1+cldn1.debian.tar.gz
Checksums-Sha256: 
 166eaccde933381da9516a2b70ad0f447d7cec4b603d07b9a916032b215b90cc 12143820 php7.3_7.3.33.orig.tar.xz
 10ac7008ee947ff9b0d67380aa08cb3d0551224bc0a9cc8367bb09626e3b9f21 192742 php7.3_7.3.33-35+debian7.1+cldn1.debian.tar.gz
Files: 
 eeabb2140c04da85c86389197421f890 12143820 php7.3_7.3.33.orig.tar.xz
 b7eadd803288284d6634d5f6e7cc96c8 192742 php7.3_7.3.33-35+debian7.1+cldn1.debian.tar.gz

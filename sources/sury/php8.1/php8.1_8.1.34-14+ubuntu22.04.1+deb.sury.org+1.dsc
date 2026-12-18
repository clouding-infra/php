-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.1
Binary: libapache2-mod-php8.1, libphp8.1-embed, php8.1, php8.1-cgi, php8.1-cli, php8.1-dev, php8.1-fpm, php8.1-litespeed, php8.1-phpdbg, php8.1-xsl, php8.1-bcmath, php8.1-bz2, php8.1-common, php8.1-curl, php8.1-dba, php8.1-enchant, php8.1-gd, php8.1-gmp, php8.1-imap, php8.1-interbase, php8.1-intl, php8.1-ldap, php8.1-mbstring, php8.1-mysql, php8.1-odbc, php8.1-opcache, php8.1-pgsql, php8.1-pspell, php8.1-readline, php8.1-snmp, php8.1-soap, php8.1-sqlite3, php8.1-sybase, php8.1-tidy, php8.1-xml, php8.1-zip
Architecture: any all
Version: 8.1.34-14+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.1
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.1
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.1 deb httpd optional arch=any
 libphp8.1-embed deb php optional arch=any
 php8.1 deb php optional arch=all
 php8.1-bcmath deb php optional arch=any
 php8.1-bz2 deb php optional arch=any
 php8.1-cgi deb php optional arch=any
 php8.1-cli deb php optional arch=any
 php8.1-common deb php optional arch=any
 php8.1-curl deb php optional arch=any
 php8.1-dba deb php optional arch=any
 php8.1-dev deb php optional arch=any
 php8.1-enchant deb php optional arch=any
 php8.1-fpm deb php optional arch=any
 php8.1-gd deb php optional arch=any
 php8.1-gmp deb php optional arch=any
 php8.1-imap deb php optional arch=any
 php8.1-interbase deb php optional arch=any
 php8.1-intl deb php optional arch=any
 php8.1-ldap deb php optional arch=any
 php8.1-litespeed deb php optional arch=any
 php8.1-mbstring deb php optional arch=any
 php8.1-mysql deb php optional arch=any
 php8.1-odbc deb php optional arch=any
 php8.1-opcache deb php optional arch=any
 php8.1-pgsql deb php optional arch=any
 php8.1-phpdbg deb php optional arch=any
 php8.1-pspell deb php optional arch=any
 php8.1-readline deb php optional arch=any
 php8.1-snmp deb php optional arch=any
 php8.1-soap deb php optional arch=any
 php8.1-sqlite3 deb php optional arch=any
 php8.1-sybase deb php optional arch=any
 php8.1-tidy deb php optional arch=any
 php8.1-xml deb php optional arch=any
 php8.1-xsl deb php optional arch=all
 php8.1-zip deb php optional arch=any
Checksums-Sha1:
 919a57365b2e7393e29ca2183124f1e63d2bd895 11903896 php8.1_8.1.34.orig.tar.xz
 7a9484941dd719ea9983fc1fd44dab86967571fd 186284 php8.1_8.1.34-14+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 ffa9e0982e82eeaea848f57687b425ed173aa278fe563001310ae2638db5c251 11903896 php8.1_8.1.34.orig.tar.xz
 6092dd03ff5b001a269b65c772a1e5991a2817eec5e31f4605f87de9bc7dc755 186284 php8.1_8.1.34-14+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 73c7f2a56f76bbaa4510b413a8468d8e 11903896 php8.1_8.1.34.orig.tar.xz
 6ddc74dada0937a9e5c31f8080be86f9 186284 php8.1_8.1.34-14+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr/VYxfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/yiAQ//V6SAtDz/vxnv94Ebo7FjVds7qEPIv4jZNpjTVdNAYCQ0fM2me196Pno+
ODzTyXdeYziZQj341C06HbL8mvjBy+kxJZV2N2lyWLy2IgXrJlMQju1Tcl9vhnai
19E5cVBV1HvUYrOKD7QwQrv//zNGPWGLRT1hE5zxRwyidyn9c6aw/xEYgvdrp/GY
/RUEixYGiMYRhTL0l0qkOFPN+tBo+oTds3Vm8Sr2W00dyQktLGKRMHv9zUiqAOoH
ANmzeEQ/n56TygDkE2YHnsSy8ZQ61zS/avYt9VWxUE1+iUhW2dTZjgvI7bo36oMT
5k4eZnnJUVcE79yMDCA2GAc9LE9Wav6BRCnhvEVl8jhwuOvhyVF+gZmmBTdJXmd0
QQVPi75Q6di2lEluFlC9AnZlBnSnDv35AxmQXW42t+hiUlM7KNzvaFv7q2mO1ZoR
ZUcsYMKU76g1uHW+2TzNwfVvbKYGs+3IG8OvdH8sjzEvXSS3rNLuqo55NZtl6D/K
6F7f4E/wDouCpsytY2ex5tr+1A0j4xjsAc6TClqxSjvlC2gwfbkFIBLgQQWraaxF
wM3LF6qnHTXeF5NAH7/F6bxZPuT2r7uBnisr62EruNlHFoAjf4KnKt0eaBF/8QA6
+NOOoKE2P1xeiEW8F+S4gmbBUX3S7KsX9Z7RS/5WYHOGbTeAW9A=
=K4ar
-----END PGP SIGNATURE-----

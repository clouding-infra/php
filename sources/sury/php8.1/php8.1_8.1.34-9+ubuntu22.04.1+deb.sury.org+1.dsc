-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.1
Binary: libapache2-mod-php8.1, libphp8.1-embed, php8.1, php8.1-bcmath, php8.1-bz2, php8.1-cgi, php8.1-cli, php8.1-common, php8.1-curl, php8.1-dba, php8.1-dev, php8.1-enchant, php8.1-fpm, php8.1-gd, php8.1-gmp, php8.1-imap, php8.1-interbase, php8.1-intl, php8.1-ldap, php8.1-litespeed, php8.1-mbstring, php8.1-mysql, php8.1-odbc, php8.1-opcache, php8.1-pgsql, php8.1-phpdbg, php8.1-pspell, php8.1-readline, php8.1-snmp, php8.1-soap, php8.1-sqlite3, php8.1-sybase, php8.1-tidy, php8.1-xml, php8.1-xsl, php8.1-zip
Architecture: any all
Version: 8.1.34-9+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.1
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.1
Testsuite: autopkgtest
Testsuite-Triggers: apache2, wget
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
 6320a1667e44225deb56d6474e437dc053cbd342 147608 php8.1_8.1.34-9+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 ffa9e0982e82eeaea848f57687b425ed173aa278fe563001310ae2638db5c251 11903896 php8.1_8.1.34.orig.tar.xz
 066c73900215dc6000ee71909aad81cfca6f1ca200a20395155df7c826194ea0 147608 php8.1_8.1.34-9+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 73c7f2a56f76bbaa4510b413a8468d8e 11903896 php8.1_8.1.34.orig.tar.xz
 4c850f5cf83846c175722dc4dcc4e346 147608 php8.1_8.1.34-9+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmrYy95fFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/y3mA/+MOWbD9sNDhSCLY9N0/MJfuSWx8VKmmucTpjFiXLFOJnV7LkeB/232OlB
d7sF3ftm5RLeVhrjaV20EhFsHWEfrv99tZ7o2NzDQl9j78qq/i3Qaotp3W1QpuYm
JdkBKfjn5RsB0zKFxK7fKth3eN/cBqn5Wpu+80mt+GNDghfRaSQoIOBFfrn+t8d3
JjXzxvV43kU+iuQkS3o8iwxPEKmt8HI+2j78dqEst8ZOf3CLbam5Jjm7iiU6GgWi
nzAtVgpiAqQQopVb/hNqwJQhGW3CF2rCNAmW6UpyH0WeOGJ10bWwrYneC9OGryRW
+RH3r+0VsAa5GohxDrFhiW/hSuYcBgUo96F32MJHWdOQweOsko4x0tUE7YEhpmqW
Um1Yxn0FRbQmGxpwiiSX1uZZ0GMkH+DQIC5g8qHk2urzIzFcYIlxJAjo2yW87IGl
AHqsSbCxhvnRrtCfhuUGDZY8Bx46+NI8ngCvPeFpHrZLSPDDFZtWsVFSuis1szJq
K8vDYK5nO8rZN540bJA9yu39iEjTMplsqkBUl4G9lJHtyQMfOhgDXXL3c8AmBRf8
OjT3642H20kSAXWrRH8Q8PbJUXheOgigOFzQbLAZiwSAyj1QnDzZuRkBMU81Zsx0
92U/kEBgvP2u6hzYBDgPDwlLjtDMOd37TwY6U2iIvB+dGfGkKRM=
=LNVP
-----END PGP SIGNATURE-----

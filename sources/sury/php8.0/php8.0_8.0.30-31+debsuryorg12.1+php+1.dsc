-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.0
Binary: libapache2-mod-php8.0, libphp8.0-embed, php8.0, php8.0-cgi, php8.0-cli, php8.0-dev, php8.0-fpm, php8.0-litespeed, php8.0-phpdbg, php8.0-xsl, php8.0-bcmath, php8.0-bz2, php8.0-common, php8.0-curl, php8.0-dba, php8.0-enchant, php8.0-gd, php8.0-gmp, php8.0-imap, php8.0-interbase, php8.0-intl, php8.0-ldap, php8.0-mbstring, php8.0-mysql, php8.0-odbc, php8.0-opcache, php8.0-pgsql, php8.0-pspell, php8.0-readline, php8.0-snmp, php8.0-soap, php8.0-sqlite3, php8.0-sybase, php8.0-tidy, php8.0-xml, php8.0-zip
Architecture: any all
Version: 1:8.0.30-31+debsuryorg12.1+php+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.0
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.0
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.0 deb httpd optional arch=any
 libphp8.0-embed deb php optional arch=any
 php8.0 deb php optional arch=all
 php8.0-bcmath deb php optional arch=any
 php8.0-bz2 deb php optional arch=any
 php8.0-cgi deb php optional arch=any
 php8.0-cli deb php optional arch=any
 php8.0-common deb php optional arch=any
 php8.0-curl deb php optional arch=any
 php8.0-dba deb php optional arch=any
 php8.0-dev deb php optional arch=any
 php8.0-enchant deb php optional arch=any
 php8.0-fpm deb php optional arch=any
 php8.0-gd deb php optional arch=any
 php8.0-gmp deb php optional arch=any
 php8.0-imap deb php optional arch=any
 php8.0-interbase deb php optional arch=any
 php8.0-intl deb php optional arch=any
 php8.0-ldap deb php optional arch=any
 php8.0-litespeed deb php optional arch=any
 php8.0-mbstring deb php optional arch=any
 php8.0-mysql deb php optional arch=any
 php8.0-odbc deb php optional arch=any
 php8.0-opcache deb php optional arch=any
 php8.0-pgsql deb php optional arch=any
 php8.0-phpdbg deb php optional arch=any
 php8.0-pspell deb php optional arch=any
 php8.0-readline deb php optional arch=any
 php8.0-snmp deb php optional arch=any
 php8.0-soap deb php optional arch=any
 php8.0-sqlite3 deb php optional arch=any
 php8.0-sybase deb php optional arch=any
 php8.0-tidy deb php optional arch=any
 php8.0-xml deb php optional arch=any
 php8.0-xsl deb php optional arch=all
 php8.0-zip deb php optional arch=any
Checksums-Sha1:
 f6d5137d6ce3e52b6d8a582e2990913f2807add4 10821076 php8.0_8.0.30.orig.tar.xz
 d541b409672e5ce3386869e4e79e58974fe1a697 833 php8.0_8.0.30.orig.tar.xz.asc
 1fc4143ab67fda5d747f53c1252f9c126e317449 258496 php8.0_8.0.30-31+debsuryorg12.1+php+1.debian.tar.xz
Checksums-Sha256:
 216ab305737a5d392107112d618a755dc5df42058226f1670e9db90e77d777d9 10821076 php8.0_8.0.30.orig.tar.xz
 e344925525577dede041e33636c842b8a8b0b84b3e8f40535e3d25dfc8a1313a 833 php8.0_8.0.30.orig.tar.xz.asc
 8ab9584903e6ee1c4437cd7bf7c315eb0237092bb5cb16d0247567f5c6ef15da 258496 php8.0_8.0.30-31+debsuryorg12.1+php+1.debian.tar.xz
Files:
 453206c948d9504b91fcec30fcb59b75 10821076 php8.0_8.0.30.orig.tar.xz
 4970d7221879c2bdf4ffb9ef29571443 833 php8.0_8.0.30.orig.tar.xz.asc
 4929241d6269c174e0a0cf1b1b9a4e57 258496 php8.0_8.0.30-31+debsuryorg12.1+php+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr9xiJfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/yxFBAAo44FUGyRarfSeTPh+BVzJyGsQToXIpkJ6AmiPr4KodPt2ehp2heQ1azP
F0FtD6ciwTyBFE48zF0r7IKmm4njAzY+96B4bWvRuuh8kTm6GPct5ORZ8/huUHCt
acwHDmj5YdvuzyylS7U/toLAbnGzmbUJd68BDHMXQdVQ6JAoqY6GAr3/hzLjq8wu
MQTevpqIL2JtKMtCI2cau7/XQAoShjbo9fwQoF+ZmKLCDYj24bhRJ/xnIH2bQdZT
MFjN4vur2jeEDXBTcq5wyykuhp5MQ9c3Wl12oT8B7xMFTes1G7K7xLwASM4OFhpq
qF/oQrQgEFGzM6gfpzfkiHw28ceMifrmvWXZiyg5Z4Pbsw5neKODNhgtbU/j7U9c
uhUxurqBXcoSwhnPDswdfxFzBeFQCroF9LIX28/TMW1Wh9Fys2eOJpqkplGNVIUh
yRoyiIzEcDcHZiH4iCy2Qu/rEY2PDqs94Y1crdjUDCtYXUDDkFvGLtPsu43iPtKm
A9V+HhqNIR99lPVIHellyYXaT2AzcgCz6Ts7SvK3ZptZ7mLHUxrACzeptUd38Z0p
oKgHDl1HeFOkEPYPYwIs5YXKuIIvDaujE9i558xGznn4CQuNgKxleaW1gEClazRC
d6DlyHBRkQb2ALkAcEZM4GGUOjOFrqjWUFCFBAs8oUnMXt3kRtA=
=mMPF
-----END PGP SIGNATURE-----

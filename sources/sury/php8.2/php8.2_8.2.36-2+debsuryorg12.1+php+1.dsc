-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.2
Binary: libapache2-mod-php8.2, libphp8.2-embed, php8.2, php8.2-cgi, php8.2-cli, php8.2-dev, php8.2-fpm, php8.2-litespeed, php8.2-phpdbg, php8.2-xsl, php8.2-bcmath, php8.2-bz2, php8.2-common, php8.2-curl, php8.2-dba, php8.2-enchant, php8.2-gd, php8.2-gmp, php8.2-imap, php8.2-interbase, php8.2-intl, php8.2-ldap, php8.2-mbstring, php8.2-mysql, php8.2-odbc, php8.2-opcache, php8.2-pgsql, php8.2-pspell, php8.2-readline, php8.2-snmp, php8.2-soap, php8.2-sqlite3, php8.2-sybase, php8.2-tidy, php8.2-xml, php8.2-zip
Architecture: any all
Version: 8.2.36-2+debsuryorg12.1+php+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.2
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.2
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, default-libmysqlclient-dev | libmysqlclient-dev, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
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
 d22d34080c631d08a291c8e0adc6cbcdac2da33e 12229968 php8.2_8.2.36.orig.tar.xz
 3facd61f7e820566d5584024bd9d96821b6dae50 90040 php8.2_8.2.36-2+debsuryorg12.1+php+1.debian.tar.xz
Checksums-Sha256:
 df50a00d2b453096608bf2bd98a9fab9a3df8678a77b93011b65c3cfe9a018fa 12229968 php8.2_8.2.36.orig.tar.xz
 fc00133c068d70237d0d6c6be03b3d8a637866534c466b36ebf9f089c5b3bf15 90040 php8.2_8.2.36-2+debsuryorg12.1+php+1.debian.tar.xz
Files:
 93d9cae76e6311dd6e3fb8e41fdcb6af 12229968 php8.2_8.2.36.orig.tar.xz
 1bc66b600364b572cccbea90d73ba357 90040 php8.2_8.2.36-2+debsuryorg12.1+php+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmr9x1tfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/yC1RAAy0U5gHVstz0juaJVTgECb1j8VQ/vDsEFV4OCiBAEem0FwugNq6UCB61B
4boElonzNA5/SAhpWPL9Vz/x3zB1oajE44iuuqc6YzFwlfGFzKGAO72QmwUYImSM
mNtKD6Eu7Dkv/QBJ5BLit+XH1ZAYDyl48+/F7QfzCVq5fqZK23seTZhv8Qf91YLc
43/HvIr2hDGzQjoOMxq66cCoy2U3vJl/r7g2gtCfKnT1KbBqZI/Noh9E5DbKDQp/
sd7UtKRcwPlajKfEe9EN2lby3TDsGw8Kt8taiXdFNXZo8YGCVKjNk9uuodRDlfJN
vWbbqax86uQRSdjvnvxWft0lN0i/kIszNg5HpswJVWFxAeW6IhA3BQDLt6YLJ7m5
gmKtNoTWtlYHM9ZfsJvtpmCRmPJHCwloKWVkwLGfabhkKZvD1RZWE/8ssVlEYRdd
Lee+1L6oWCcY049K5kaeZcX13XbyDWW3gLymA9N0SMFIjVDPJDu37rXwMOOuyiKD
aNV/sWnB1OR4vvGRczEVHtm3g1vmiNIa35rnCeAry1B5qPL2dFDZJWd72u2D9GCB
Qr5ZaDU7eO8X474az3EOllEws4TAL2b0J1pAFsnOHrdZ2hNohJFw30cnkJmaAwz1
t9TmYyTRQ6qpIt7dbBXOtAEgcIo692ANNoDmw/dRJdfJVKvsfn8=
=07UX
-----END PGP SIGNATURE-----

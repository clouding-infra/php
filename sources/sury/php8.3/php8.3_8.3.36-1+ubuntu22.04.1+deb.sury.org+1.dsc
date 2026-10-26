-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.3
Binary: libapache2-mod-php8.3, libphp8.3-embed, php8.3, php8.3-bcmath, php8.3-bz2, php8.3-cgi, php8.3-cli, php8.3-common, php8.3-curl, php8.3-dba, php8.3-dev, php8.3-enchant, php8.3-fpm, php8.3-gd, php8.3-gmp, php8.3-imap, php8.3-interbase, php8.3-intl, php8.3-ldap, php8.3-litespeed, php8.3-mbstring, php8.3-mysql, php8.3-odbc, php8.3-opcache, php8.3-pgsql, php8.3-phpdbg, php8.3-pspell, php8.3-readline, php8.3-snmp, php8.3-soap, php8.3-sqlite3, php8.3-sybase, php8.3-tidy, php8.3-xml, php8.3-xsl, php8.3-zip
Architecture: any all
Version: 8.3.36-1+ubuntu22.04.1+deb.sury.org+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: http://www.php.net/
Standards-Version: 4.5.0.0
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.3
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.3
Testsuite: autopkgtest
Testsuite-Triggers: apache2, wget
Build-Depends: debhelper (>= 9.20160709~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, chrpath, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], flex, freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libevent-dev (>= 1.4.11), libexpat1-dev (>= 1.95.2-2.1), libffi-dev, libfreetype6-dev, libgcrypt20-dev (>> 1.6.3) | libgcrypt11-dev (<< 1.5.4), libgd-dev (>= 2.1.0) | libgd2-dev, libglib2.0-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libmagic-dev, libmhash-dev (>= 0.8.8), libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libwrap0-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php8.3 deb httpd optional arch=any
 libphp8.3-embed deb php optional arch=any
 php8.3 deb php optional arch=all
 php8.3-bcmath deb php optional arch=any
 php8.3-bz2 deb php optional arch=any
 php8.3-cgi deb php optional arch=any
 php8.3-cli deb php optional arch=any
 php8.3-common deb php optional arch=any
 php8.3-curl deb php optional arch=any
 php8.3-dba deb php optional arch=any
 php8.3-dev deb php optional arch=any
 php8.3-enchant deb php optional arch=any
 php8.3-fpm deb php optional arch=any
 php8.3-gd deb php optional arch=any
 php8.3-gmp deb php optional arch=any
 php8.3-imap deb php optional arch=any
 php8.3-interbase deb php optional arch=any
 php8.3-intl deb php optional arch=any
 php8.3-ldap deb php optional arch=any
 php8.3-litespeed deb php optional arch=any
 php8.3-mbstring deb php optional arch=any
 php8.3-mysql deb php optional arch=any
 php8.3-odbc deb php optional arch=any
 php8.3-opcache deb php optional arch=any
 php8.3-pgsql deb php optional arch=any
 php8.3-phpdbg deb php optional arch=any
 php8.3-pspell deb php optional arch=any
 php8.3-readline deb php optional arch=any
 php8.3-snmp deb php optional arch=any
 php8.3-soap deb php optional arch=any
 php8.3-sqlite3 deb php optional arch=any
 php8.3-sybase deb php optional arch=any
 php8.3-tidy deb php optional arch=any
 php8.3-xml deb php optional arch=any
 php8.3-xsl deb php optional arch=all
 php8.3-zip deb php optional arch=any
Checksums-Sha1:
 dd7f1b7169cd0ec27dccfbf7e58aa219e2abbaea 12669456 php8.3_8.3.36.orig.tar.xz
 021fa9a8dd05fa5d58c6209583f46c813b11efad 82244 php8.3_8.3.36-1+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Checksums-Sha256:
 dd54693aa334c5c4d72e9aee96b082c2473750a18a6c1d105789c93a3b1692fd 12669456 php8.3_8.3.36.orig.tar.xz
 b880d6ddb880db0e48753c2b990a73b00b2f01772447ea0aeabef8a3639fd5f5 82244 php8.3_8.3.36-1+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz
Files:
 0fab641bb747c52c2cf70cde9ef33bc0 12669456 php8.3_8.3.36.orig.tar.xz
 4cdfc12940e8cf68e591b3978127f74b 82244 php8.3_8.3.36-1+ubuntu22.04.1+deb.sury.org+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKSBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmrYzQZfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/zy7Q/4rAnxGVlCdqDOv7rNTumTOi3fVS4hdSSgoebVxWtVD4BaJZ8DKseFL0tO
ud/nYz1UpEW5+nLuMTaD7j5YGv2e2LOLDI0Bzoq48FlBpHnXKQvHxoGICqfNJ55B
S/IhwYUstWaQ4uP9d5+FwsFuLOV+XDyIZguVAGX2jtT0KC5PNasfv9v6StlXWsJQ
j+R2CnUJlm4VLFQaE986Uzn05XXPP6jtW+b21NroOGKVmBhWOc13XKeW5D2EVDZd
8X+NFKK6nBWwCfXz0BJmGxCeQPT2ea9STMGwj5BzFq0S+RzbtwutSEHB25eMgKhT
m2nVfUu9sYqYRVyY6ovlRU8XAH25aLItgPaT8d7CkITEfMflgO6micDWkjsYJaL1
uSHAkxkCED06AvUeLjkYxZ686U42h0kF6ieemhMp0sdPUBE3oI0ZVJ1V2yFPj/Jc
pIXqlwNE1kG3h8y5wACzDf8riwVXynwi9tcpByV4OEjsxYsE5XlqON4Sjchcm6p9
ALoR6NWdmfq5JzYQ70eYiyYflgwvnSOIHS8fmKc7U+QDpaAocUgyNUrJY+d6jq6u
9GutI6tzAL6byR2CYbRm2Nsgm72oLkBKfTAZcbHueXh7fUHXc9Yxt6L4WZIXjGnl
PPP84rVGYdf2K5b55ivacdkt/frFpcL03Oz2M4keu1uUz5TA3w==
=GyrX
-----END PGP SIGNATURE-----

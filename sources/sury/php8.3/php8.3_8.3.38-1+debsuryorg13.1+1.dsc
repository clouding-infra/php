-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php8.3
Binary: libapache2-mod-php8.3, libphp8.3-embed, php8.3, php8.3-cgi, php8.3-cli, php8.3-dev, php8.3-fpm, php8.3-litespeed, php8.3-phpdbg, php8.3-xsl, php8.3-bcmath, php8.3-bz2, php8.3-common, php8.3-curl, php8.3-dba, php8.3-enchant, php8.3-gd, php8.3-gmp, php8.3-imap, php8.3-interbase, php8.3-intl, php8.3-ldap, php8.3-mbstring, php8.3-mysql, php8.3-odbc, php8.3-opcache, php8.3-pgsql, php8.3-pspell, php8.3-readline, php8.3-snmp, php8.3-soap, php8.3-sqlite3, php8.3-sybase, php8.3-tidy, php8.3-xml, php8.3-zip
Architecture: any all
Version: 8.3.38-1+debsuryorg13.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/8.3
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/8.3
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libargon2-dev | libargon2-0-dev, libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libffi-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, liblmdb-dev, libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre2-dev (>= 10.30), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, tzdata, unixodbc-dev, zlib1g-dev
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
 8aa6e8eb74dad5efbf6502aa9692d3d9218fc9cc 12701908 php8.3_8.3.38.orig.tar.xz
 e9d9e1611880e8716d507b1e9dad2a8a6d711b79 92408 php8.3_8.3.38-1+debsuryorg13.1+1.debian.tar.xz
Checksums-Sha256:
 c66ae4a604629c44af9a702a60961053cbc989c3b1796c5d8f525a5a8f0ea415 12701908 php8.3_8.3.38.orig.tar.xz
 cf97f4e24f4b8d261a3b614b0a12a3cd75f6347a0ead84bd7df41220e6d6a5a3 92408 php8.3_8.3.38-1+debsuryorg13.1+1.debian.tar.xz
Files:
 ef2eb48a5d4c43e8b5d84d585ed6f4f4 12701908 php8.3_8.3.38.orig.tar.xz
 dbd82cb63ff960ff96d1b60a3a988960 92408 php8.3_8.3.38-1+debsuryorg13.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmshrY9fFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/wkfxAAvc+OjIJaS7QinRySrSF6mPHkY8k+oxno0WYfXOLZz8t6zKtHmD1Hs5Dc
Od/g0dU/7HOSAO5z/D5Nn61vZcUW35myfOWjyLM6HSLl1jcAnf6aPFoV8QlvuM3p
R8AU0dP0LiLkeex2o3e6RdGJQ6pwf5fLLuTo+NzDd5JiLNeABv1GdvQav8DGFHj+
sTbhXSpUKdHyrO6Un1FKLfQtbjSBL7PplQmTUJTAgvFyA1W0aU6gtVuZTRXjdJUS
+PZtTSoAIZ3iEmTwpZAVvFbo5zi5ww/TyspdthVTrklsJwLzFEMr5xkxHO2m6ldB
xIbEv64SSHZBohyONurQR5eKpCH9NFIe0oRsuVdJs7YaPz7ZT4EaF/Hb8/FIk6hU
8iDi4XT4LuIzG9QxGXWChNffHR5X3zL7DXMBMS4be+JiMNRK+IwGb8K45cYDH/ap
71Pge3e9yyBZHP6WBQN/hnoh5dj0hTmc/srUfB1Dbx7xrZ+Ca9JAdYzvCiNya0mM
JLfAe2Ay3BZZnfgn7Pwbax1k+CaQruEeJJUxJwI/awEcjM3edAhpxvB+mb4cUh8J
rb2n1A8q4aN64OPhOw6is/6BdHv0rM3Pfx+umssnHIw9CO4uO5+fi38BOCwGMdhJ
BMyCBUOABqPp0Q9z9RLj57o4mxWUSp6ffooz3W57Ed4QI4W42QE=
=6BoV
-----END PGP SIGNATURE-----

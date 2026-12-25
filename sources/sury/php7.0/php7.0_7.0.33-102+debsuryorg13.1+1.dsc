-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php7.0
Binary: libapache2-mod-php7.0, libphp7.0-embed, php7.0, php7.0-cgi, php7.0-cli, php7.0-dev, php7.0-fpm, php7.0-litespeed, php7.0-phpdbg, php7.0-xsl, php7.0-bcmath, php7.0-bz2, php7.0-common, php7.0-curl, php7.0-dba, php7.0-enchant, php7.0-gd, php7.0-gmp, php7.0-imap, php7.0-interbase, php7.0-intl, php7.0-json, php7.0-ldap, php7.0-mbstring, php7.0-mcrypt, php7.0-mysql, php7.0-odbc, php7.0-pgsql, php7.0-pspell, php7.0-readline, php7.0-recode, php7.0-snmp, php7.0-soap, php7.0-sqlite3, php7.0-sybase, php7.0-tidy, php7.0-xml, php7.0-xmlrpc, php7.0-zip, php7.0-opcache
Architecture: any all
Version: 7.0.33-102+debsuryorg13.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/7.0
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/7.0
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, libmcrypt-dev, libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre3-dev (>= 2:8.35), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, librecode-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev, libxmlrpc-epi-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php7.0 deb httpd optional arch=any
 libphp7.0-embed deb php optional arch=any
 php7.0 deb php optional arch=all
 php7.0-bcmath deb php optional arch=any
 php7.0-bz2 deb php optional arch=any
 php7.0-cgi deb php optional arch=any
 php7.0-cli deb php optional arch=any
 php7.0-common deb php optional arch=any
 php7.0-curl deb php optional arch=any
 php7.0-dba deb php optional arch=any
 php7.0-dev deb php optional arch=any
 php7.0-enchant deb php optional arch=any
 php7.0-fpm deb php optional arch=any
 php7.0-gd deb php optional arch=any
 php7.0-gmp deb php optional arch=any
 php7.0-imap deb php optional arch=any
 php7.0-interbase deb php optional arch=any
 php7.0-intl deb php optional arch=any
 php7.0-json deb php optional arch=any
 php7.0-ldap deb php optional arch=any
 php7.0-litespeed deb php optional arch=any
 php7.0-mbstring deb php optional arch=any
 php7.0-mcrypt deb php optional arch=any
 php7.0-mysql deb php optional arch=any
 php7.0-odbc deb php optional arch=any
 php7.0-opcache deb php optional arch=any
 php7.0-pgsql deb php optional arch=any
 php7.0-phpdbg deb php optional arch=any
 php7.0-pspell deb php optional arch=any
 php7.0-readline deb php optional arch=any
 php7.0-recode deb php optional arch=any
 php7.0-snmp deb php optional arch=any
 php7.0-soap deb php optional arch=any
 php7.0-sqlite3 deb php optional arch=any
 php7.0-sybase deb php optional arch=any
 php7.0-tidy deb php optional arch=any
 php7.0-xml deb php optional arch=any
 php7.0-xmlrpc deb php optional arch=any
 php7.0-xsl deb php optional arch=all
 php7.0-zip deb php optional arch=any
Checksums-Sha1:
 fef2bfd1285325a4ac2c367fab6a9062c144a790 12033040 php7.0_7.0.33.orig.tar.xz
 af5d33f0ba97a8f28b133dc1855154ae7a295777 1112800 php7.0_7.0.33-102+debsuryorg13.1+1.debian.tar.xz
Checksums-Sha256:
 ab8c5be6e32b1f8d032909dedaaaa4bbb1a209e519abb01a52ce3914f9a13d96 12033040 php7.0_7.0.33.orig.tar.xz
 4a423b239dd9770c4c4fd11ff3f1729d9a810ac891902dd9bb64f9e55040a1b8 1112800 php7.0_7.0.33-102+debsuryorg13.1+1.debian.tar.xz
Files:
 a6d7c355d023301a1a9ec8b4f32a4856 12033040 php7.0_7.0.33.orig.tar.xz
 beb7ad25079a3d3118513d4c2e4563a6 1112800 php7.0_7.0.33-102+debsuryorg13.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmsiWB1fFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/xa0Q//Qqyja60JsWWslXhNUe4PxiPyQpyxSBnLOgQhtyV8io03AA3jzM0jHfYy
6nvNDgIUqq3FqeadmZfIt4PuDiTxIlZZIjmveRXU2dkpyu9J+XOtNf7T0gbNg69c
18VmeDdCg9srDRsidxxI5kwUU+FxYQJY3sMq/N8wn+9ZFw3WM3qm1YtLbEtwQJ9N
gbp3CBr+Lvg3E4JhoeebYvcapRhnO+O72l4kqMF6vtpdhmoWxnzaRAqOpEDukUfC
ZPR7eBZnjQYLBWY4MkwMejOUEMEjf/50WqUhrxV+hH9rh7EG1dXV5kIci95IOPnr
6PVnmPcg9JBueaHG6RfTs5uMsYWNZul81LmfUrVcrgAs5/XQwo7WFTjXsJqbYVVh
/K2d0mpEur8Zu2aYl3hUWlChcP3V2CKr77WNdM66yN9xzu18xmfnebjPjrYUn/TO
otkLQipLLFcaRN5aETfSloR8C/yIiMBi+rzMDIvqLoCoIIeppOBTcClww+hfHa4O
Ys8ssKipYZeVy9nb6aqqFPhJDG9eLd94CMmc2hNyDJvrH8pab86pp6WBDBlOiEtw
QuE3Rh6/ypOtFR3dhOc8EwMdTL58Rd/kgqaiEzvbRX3bHu+IGQgD/MLUDHf4I7vU
EQmcBSpk+SAnM+BxlOkpsEVWnjD+qgE4KkeZemBRqQAvjTld944=
=JF0P
-----END PGP SIGNATURE-----

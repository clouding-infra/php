-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: php7.1
Binary: libapache2-mod-php7.1, libphp7.1-embed, php7.1, php7.1-cgi, php7.1-cli, php7.1-dev, php7.1-fpm, php7.1-litespeed, php7.1-phpdbg, php7.1-xsl, php7.1-bcmath, php7.1-bz2, php7.1-common, php7.1-curl, php7.1-dba, php7.1-enchant, php7.1-gd, php7.1-gmp, php7.1-imap, php7.1-interbase, php7.1-intl, php7.1-json, php7.1-ldap, php7.1-mbstring, php7.1-mcrypt, php7.1-mysql, php7.1-odbc, php7.1-pgsql, php7.1-pspell, php7.1-readline, php7.1-recode, php7.1-snmp, php7.1-soap, php7.1-sqlite3, php7.1-sybase, php7.1-tidy, php7.1-xml, php7.1-xmlrpc, php7.1-zip, php7.1-opcache
Architecture: any all
Version: 7.1.33-91+debsuryorg13.1+1
Maintainer: Debian PHP Maintainers <team+pkg-php@tracker.debian.org>
Uploaders: Ondřej Surý <ondrej@debian.org>, Lior Kaplan <kaplan@debian.org>
Homepage: https://www.php.net/
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/php-team/php/-/tree/debian/main/7.1
Vcs-Git: https://salsa.debian.org/php-team/php.git -b debian/main/7.1
Testsuite: autopkgtest
Testsuite-Triggers: apache2, base-files, language-pack-de, locales-all, netbase, openssl, tzdata-legacy, wget
Build-Depends: debhelper (>= 10~), dh-apache2, dpkg-dev (>= 1.16.1~), apache2-bin (>= 2.4), apache2-dev (>= 2.4), autoconf (>= 2.63), automake, bison, firebird-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.5-dev [!hurd-any !m68k !hppa !ppc64] | firebird2.1-dev [!hurd-any !m68k !hppa !ppc64], freetds-dev, libacl1-dev, libapparmor-dev [linux-any], libapr1-dev (>= 1.2.7-8), libbz2-dev, libc-client-dev, libcurl4-openssl-dev | libcurl-dev, libdb-dev, libedit-dev (>= 2.11-20080614-4), libenchant-2-dev | libenchant-dev, libfreetype6-dev, libgd-dev (>= 2.1.0) | libgd2-dev, libgmp3-dev, libicu-dev, libjpeg-dev | libjpeg62-dev, libkrb5-dev, libldap2-dev, libmcrypt-dev, libnss-myhostname [linux-any], libonig-dev, libpam0g-dev, libpcre3-dev (>= 2:8.35), libpng-dev, libpq-dev, libpspell-dev, libqdbm-dev, librecode-dev, libsasl2-dev, libsnmp-dev, libsodium-dev, libsqlite3-dev, libssl-dev, libsystemd-dev [linux-any], libtidy-dev (>= 1:5.2.0), libtool (>= 2.2), libwebp-dev, libxml2-dev, libxmlrpc-epi-dev, libxslt1-dev (>= 1.0.18), libzip-dev (>= 1.0.0), locales-all | language-pack-de, netbase, netcat-openbsd, php-common, re2c, systemtap-sdt-dev, tzdata, unixodbc-dev, zlib1g-dev
Build-Conflicts: bind-dev, libxmlrpc-core-c3-dev
Package-List:
 libapache2-mod-php7.1 deb httpd optional arch=any
 libphp7.1-embed deb php optional arch=any
 php7.1 deb php optional arch=all
 php7.1-bcmath deb php optional arch=any
 php7.1-bz2 deb php optional arch=any
 php7.1-cgi deb php optional arch=any
 php7.1-cli deb php optional arch=any
 php7.1-common deb php optional arch=any
 php7.1-curl deb php optional arch=any
 php7.1-dba deb php optional arch=any
 php7.1-dev deb php optional arch=any
 php7.1-enchant deb php optional arch=any
 php7.1-fpm deb php optional arch=any
 php7.1-gd deb php optional arch=any
 php7.1-gmp deb php optional arch=any
 php7.1-imap deb php optional arch=any
 php7.1-interbase deb php optional arch=any
 php7.1-intl deb php optional arch=any
 php7.1-json deb php optional arch=any
 php7.1-ldap deb php optional arch=any
 php7.1-litespeed deb php optional arch=any
 php7.1-mbstring deb php optional arch=any
 php7.1-mcrypt deb php optional arch=any
 php7.1-mysql deb php optional arch=any
 php7.1-odbc deb php optional arch=any
 php7.1-opcache deb php optional arch=any
 php7.1-pgsql deb php optional arch=any
 php7.1-phpdbg deb php optional arch=any
 php7.1-pspell deb php optional arch=any
 php7.1-readline deb php optional arch=any
 php7.1-recode deb php optional arch=any
 php7.1-snmp deb php optional arch=any
 php7.1-soap deb php optional arch=any
 php7.1-sqlite3 deb php optional arch=any
 php7.1-sybase deb php optional arch=any
 php7.1-tidy deb php optional arch=any
 php7.1-xml deb php optional arch=any
 php7.1-xmlrpc deb php optional arch=any
 php7.1-xsl deb php optional arch=all
 php7.1-zip deb php optional arch=any
Checksums-Sha1:
 fbcc9ab926f793e1031864c7c268ba7bfd244d70 12370228 php7.1_7.1.33.orig.tar.xz
 4e1415fa29bf922220911e96c97930e6c8c9f40a 402596 php7.1_7.1.33-91+debsuryorg13.1+1.debian.tar.xz
Checksums-Sha256:
 bd7c0a9bd5433289ee01fd440af3715309faf583f75832b64fe169c100d52968 12370228 php7.1_7.1.33.orig.tar.xz
 460a2e5b0a2ae7ea855586cd253d5872073c122ead084ef64673226eaad9a4a2 402596 php7.1_7.1.33-91+debsuryorg13.1+1.debian.tar.xz
Files:
 b27bb5ce72995bc0ea56276e156be889 12370228 php7.1_7.1.33.orig.tar.xz
 cb05d44e947346a5e9e2e778a358da89 402596 php7.1_7.1.33-91+debsuryorg13.1+1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEahqteuW0AcbiWaeyVwZ7qhMUx/wFAmshmaZfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDZB
MUFBRDdBRTVCNDAxQzZFMjU5QTdCMjU3MDY3QkFBMTMxNEM3RkMACgkQVwZ7qhMU
x/zB8RAArgOGWvGtiUByt2ZRVwJE4Sb9vi16wnM6oObFuFYtgEIUa1UycmE7mDNj
LXNX5MEbFQLBRsQkAQG/Px0tuH7+/mUCJSTefPBZCAu7kHIa+OXHDBTx2Nr08sG9
89WaZElXUnesdOXxlFbZUdNY4RcMfrwgSHoDGHykkw4NjnGbt3aomD0vmgPJvQsa
I2w83CzJJcAKurRSgtha5Y0H+FhETdG47Z5v4VNwzlOoPs2UrwByKS8AflKUqhdC
eOl800qrKECI52s25ek2swdvEaHDjq1o3HeDxWGNSQ5fZC0aE8JqyIs0w/pjDDA2
Skcoz0uDNLgUMtgJd7++09B2s7OdxSFQsLaoeKO6e9qnE8jsRDxTsyEHKrgondeu
UBrKRwl7aJs1Rg2v3rdVWzoCJp+ui0Opx70ItKpVwVygOjGQg2nZRwnH+eKPWLey
iNkQEqHXeUesPUZtvwXv+NUgcI62trkJ6Y3LAGb8SHWY0TGe0WrOFbQofi0C46i/
dHPJq0oTuL12D4/53LsxvAnlpGGXUdcDvuAk4gsvdwIQ00VIQ1UYxn+O0XPuXIIp
70kJS6Zj2oZNJQRsnpCUfRFzDmztorAruJmDOQrXWJ8S9HuIOVG/K2Z88eAjkslX
R5xg8Jc/KLWbOllykEeQkNDiNWCLdxK0dTdAxgDfpQAB/6TOAns=
=eCTq
-----END PGP SIGNATURE-----

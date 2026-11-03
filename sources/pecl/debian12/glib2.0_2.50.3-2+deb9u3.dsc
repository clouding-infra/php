-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: glib2.0
Binary: libglib2.0-0, libglib2.0-tests, libglib2.0-udeb, libglib2.0-bin, libglib2.0-dev, libglib2.0-0-dbg, libglib2.0-data, libglib2.0-doc, libgio-fam
Architecture: any all
Version: 2.50.3-2+deb9u3
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Andreas Henriksson <andreas@fatal.se>, Iain Lane <laney@debian.org>, Michael Biebl <biebl@debian.org>
Homepage: http://www.gtk.org/
Standards-Version: 3.9.8
Vcs-Browser: https://salsa.debian.org/gnome-team/glib
Vcs-Git: https://salsa.debian.org/gnome-team/glib.git -b debian/stretch
Testsuite: autopkgtest
Testsuite-Triggers: build-essential, dbus, dbus-x11, gnome-desktop-testing, xauth, xvfb
Build-Depends: debhelper (>= 9.20141010), cdbs (>= 0.4.93), dh-autoreconf, dh-exec, pkg-config (>= 0.16.0), gettext, autotools-dev, gnome-pkg-tools (>= 0.11), dpkg-dev (>= 1.17.14), libelf-dev (>= 0.142), libmount-dev (>= 2.28) [linux-any], libpcre3-dev (>= 1:8.35), gtk-doc-tools (>= 1.20), libselinux1-dev [linux-any], linux-libc-dev [linux-any], libgamin-dev [!linux-any] | libfam-dev [!linux-any], zlib1g-dev, desktop-file-utils <!nocheck>, dbus <!nocheck>, shared-mime-info <!nocheck>, tzdata <!nocheck>, xterm <!nocheck>, python3:any (>= 2.7.5-5~), python3-dbus <!nocheck>, python3-gi <!nocheck>, libxml2-utils, xsltproc, docbook-xml, docbook-xsl, libffi-dev (>= 3.0.0)
Package-List:
 libgio-fam deb libs optional arch=hurd-any,kfreebsd-any
 libglib2.0-0 deb libs optional arch=any
 libglib2.0-0-dbg deb debug extra arch=any
 libglib2.0-bin deb misc optional arch=any
 libglib2.0-data deb libs optional arch=all
 libglib2.0-dev deb libdevel optional arch=any
 libglib2.0-doc deb doc optional arch=all
 libglib2.0-tests deb libs optional arch=any
 libglib2.0-udeb udeb debian-installer optional arch=any
Checksums-Sha1:
 3177471fb11fd2fd5abb77ec0675ee0049521009 7589284 glib2.0_2.50.3.orig.tar.xz
 6a583e13bf5232d4dca9f968a23d89abb9acebd9 87720 glib2.0_2.50.3-2+deb9u3.debian.tar.xz
Checksums-Sha256:
 82ee94bf4c01459b6b00cb9db0545c2237921e3060c0b74cff13fbc020cfd999 7589284 glib2.0_2.50.3.orig.tar.xz
 c8c0b58d5cb5c510546bfbaa6289ac93417dbac6efeb289d938d816458a358c8 87720 glib2.0_2.50.3-2+deb9u3.debian.tar.xz
Files:
 381ab22934f296750d036aa55a397ded 7589284 glib2.0_2.50.3.orig.tar.xz
 bbf0df279a55f4db2ce4acbf6008030b 87720 glib2.0_2.50.3-2+deb9u3.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKjBAEBCgCNFiEErPPQiO8y7e9qGoNf2a0UuVE7UeQFAmKd9MdfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldEFD
RjNEMDg4RUYzMkVERUY2QTFBODM1RkQ5QUQxNEI5NTEzQjUxRTQPHGFwb0BkZWJp
YW4ub3JnAAoJENmtFLlRO1HkMg0P/1s05cdDRqDeHxSxdanqGXAnQDn9e/uFod7B
pQhSrI/NDp2CPqwDA3AFvEwJccbnmOI4dDOv5BKkrEjc5KUK8BHPNZbuGjYYUtTO
K0v3u80Aw0aALR8D0GAiYQFU3pgBMpOMzIcwW33KnXbSewm09kdoK5vlxIG6SVv6
w8Gb02mMTKGCVECVeClubjs591f772dLN/+ug/Rr76wXOS9xkO/Q8GXOlQYCsNb2
LWyJFrOsQIXsYi6nxPDpO+HYZuqo5b5hR1/docoG8ufvAsdtnIg8FlkFrMONKqqt
rRnRKOJ0Yoq8pcPYaf4kWFvFYI3vdmQnm5Wb4MPFCkwdRlMYZkt+n89uziCHmdyQ
ZGnj8BOPPcN+jvq8er5TvP3nN2vmdBJ2YOkVKxu7EdIiFTfdP3iwS1xubl/sEIQO
bhcuHB1l32TmDKksLzApoYLjwUz8muxgIvUffmOtDnf/mApONoNaZdUwt5eFT6rQ
ebidKE1R9JX9WA3zx+YWjbyS5fDoKl1biFxjdHW0RzX6qZuKMiEuviIlas4SoLHu
/ZDWthM6mBb7EXO5YUdmMUKfTlqv8cd9AW2ujqfKnN8gc43isSYMdi0Y6Hi9uMTC
qxHxw6OdqDtpeoKgzO9Tqy4E4jZuydNye/ghBHi8U5DV5NDA4zeM5igGOGwElIcB
LslxFaPR
=GjSS
-----END PGP SIGNATURE-----

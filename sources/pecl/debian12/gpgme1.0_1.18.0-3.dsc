-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

Format: 3.0 (quilt)
Source: gpgme1.0
Binary: libgpgme-dev, libgpgme11, python3-gpg, libqgpgme15, libgpgmepp6, libgpgmepp-dev, libgpgmepp-doc
Architecture: any all
Version: 1.18.0-3
Maintainer: Debian GnuPG Maintainers <pkg-gnupg-maint@lists.alioth.debian.org>
Uploaders:  Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
Homepage: https://www.gnupg.org/related_software/gpgme/
Standards-Version: 4.6.1
Vcs-Browser: https://salsa.debian.org/debian/gpgme
Vcs-Git: https://salsa.debian.org/debian/gpgme.git
Testsuite: autopkgtest
Testsuite-Triggers: gcc, libc6-dev, python3-all
Build-Depends: automake (>= 1.14), debhelper-compat (= 13), dh-python, gnupg-agent, gnupg2 | gnupg (>= 2), gpgsm, libassuan-dev (>= 2.4.2), libgpg-error-dev (>= 1.36), libpython3-all-dev, pkg-config, python3-all-dev:any, qtbase5-dev, scdaemon, swig, texinfo
Build-Depends-Indep: doxygen, graphviz
Package-List:
 libgpgme-dev deb libdevel optional arch=any
 libgpgme11 deb libs optional arch=any
 libgpgmepp-dev deb libdevel optional arch=any
 libgpgmepp-doc deb doc optional arch=all
 libgpgmepp6 deb libs optional arch=any
 libqgpgme15 deb libs optional arch=any
 python3-gpg deb python optional arch=any
Checksums-Sha1:
 d559f7994f9dfd1af611f1f14313b2abbea2a33b 1762323 gpgme1.0_1.18.0.orig.tar.bz2
 456669b0bb71504f7e8921a1d73decce0f88d966 390 gpgme1.0_1.18.0.orig.tar.bz2.asc
 bc9b1169ac3f21a4d313a48ad352e14b9e2e1644 26436 gpgme1.0_1.18.0-3.debian.tar.xz
Checksums-Sha256:
 361d4eae47ce925dba0ea569af40e7b52c645c4ae2e65e5621bf1b6cdd8b0e9e 1762323 gpgme1.0_1.18.0.orig.tar.bz2
 61efa5372ea178285b3ebf8be8c26edac2ac883a9cd6085e4ad608b6c2f772b6 390 gpgme1.0_1.18.0.orig.tar.bz2.asc
 1cef1b54c5e68bf0779287662a482ca1f8d0d6166df7c6b25ddafab680dcdd80 26436 gpgme1.0_1.18.0-3.debian.tar.xz
Files:
 98f25a7e494d294c4b2c1a769113510e 1762323 gpgme1.0_1.18.0.orig.tar.bz2
 081f4168f027d77e280b6c32306663db 390 gpgme1.0_1.18.0.orig.tar.bz2.asc
 48525a00525f425125dcbe763854770f 26436 gpgme1.0_1.18.0-3.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQttUkcnfDcj0MoY88+nXFzcd5WXAUCY3q/BwAKCRA+nXFzcd5W
XKwtAQD3xrZd2vaAeR7cKlWuLfBEt4vX7qzbZ8nscE5eVU4NsAEA+wnK46ifJtzl
wOa63x1/OVWEXrr0Ue0hw6Uf4FvjMw0=
=Q61P
-----END PGP SIGNATURE-----

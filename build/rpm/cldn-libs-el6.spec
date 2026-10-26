# Private libraries for one Remi PHP SCL on EL6 (php-repos.clouding.io), PHP >= 7.4.
# EL6 ships OpenSSL 1.0.1e, libxml2 2.7.6, curl 7.19, PostgreSQL 8.4 libpq, zlib 1.2.3 and SQLite 3.6.20, all older
# than PHP 7.4-8.5 need. These copies live only inside the SCL tree (/opt/remi/phpXY/root/usr/lib64, RPATH); the system
# libraries are not touched. Sources: AlmaLinux 8 openssl-1.1.1k-18.el8_6 (64 patches), libxml2-2.9.7-21.el8_10.10,
# libxslt-1.1.32-6.4.el8_10, curl-7.61.1-34.el8_10.13, zlib-1.2.11-25.el8, libpq-13.23-2.el8_10, sqlite-3.26.0-21.el8_10,
# as prepared trees with all distribution patches applied (the same trees as EL7's cldn-libs), no further source changes.
# zlib and SQLite are static and in -devel only (linked into PHP with their symbols hidden).
# usage: rpmbuild -ba --define "scl_php php74" cldn-libs-el6.spec
%global sclname %{?scl_php}%{!?scl_php:php74}
%global proot   /opt/remi/%{sclname}/root/usr
%global plib    %{proot}/lib64
%global debug_package %{nil}
# private copies of libraries EL6 also has (libxml2, libxslt, libcurl, libpq): never advertise them as providers of the
# system sonames, and never let their own (versioned) sonames be "satisfied" by the older system copies (rpm 4.8
# filter macros; each private library is found through the RPATH and this package ships them all). libssl.so.1.1/libcrypto.so.1.1 stay provided: no EL6 package has them, and
# PHP's automatic dependencies on them are satisfied by this package.
%{?filter_setup:
%filter_provides_in %{plib}/libxml2\.so
%filter_provides_in %{plib}/libxslt\.so
%filter_provides_in %{plib}/libexslt\.so
%filter_provides_in %{plib}/libcurl\.so
%filter_provides_in %{plib}/libpq\.so
%filter_from_requires /^lib\(xml2\|xslt\|exslt\|curl\|pq\)\.so\./d
%filter_setup
}

Name:           %{sclname}-cldn-libs
Version:        1
Release:        1%{?dist}.cldn1
Summary:        Private OpenSSL 1.1.1k, libxml2 2.9.7, libxslt 1.1.32, libcurl 7.61.1 and libpq 13 for %{sclname} (EL6)
License:        OpenSSL and MIT and curl and PostgreSQL
URL:            https://php-repos.clouding.io/
Source0:        libxml2-2.9.7-21.el8_10.10-patched.tar.gz
Source1:        libxslt-1.1.32-6.4.el8_10-patched.tar.gz
Source2:        curl-7.61.1-34.el8_10.13-patched.tar.gz
Source3:        zlib-1.2.11-25.el8-patched.tar.gz
Source4:        libpq-13.23-2.el8_10-patched.tar.gz
Source5:        sqlite-3.26.0-21.el8_10-patched.tar.gz
Source6:        openssl-1.1.1k-18.el8_6-patched.tar.gz
Source7:        libffi-3.1-24.el8-patched.tar.gz
Source8:        gmp-6.1.2-11.el8-patched.tar.gz
Source9:        libsodium-1.0.18-9.el8-patched.tar.gz
BuildRequires:  tcl gcc make perl m4 zlib-devel xz-devel krb5-devel
Requires:       %{sclname}-runtime

%description
Private copies of OpenSSL 1.1.1k, libxml2 2.9.7, libxslt/libexslt 1.1.32, libcurl 7.61.1 and libpq 13 (AlmaLinux 8
sources with all security patches) installed only under %{plib} for %{sclname} on EL6, whose own libraries are too
old for PHP >= 7.4. The system libraries are not replaced.

%package devel
Summary:        Headers and pkg-config files for %{name}
Requires:       %{name}%{?_isa} = %{version}-%{release}
%description devel
Headers, unversioned .so links, pkg-config files and the static zlib/SQLite used to build %{sclname} against the
private libraries.

%prep
%setup -q -c -T -a 0 -a 1 -a 2 -a 3 -a 4 -a 5 -a 6 -a 7 -a 8 -a 9

%build
# (built in a throwaway container: OpenSSL and libxml2 are also installed to their real prefix during %%build so that
# curl, libpq and libxslt configure and link against them exactly as they will find them at run time)
B=%{_builddir}/%{name}-%{version}
# build-env (documented): devtoolset-9 (binutils 2.32) emits R_X86_64_REX_GOTPCRELX relocations, which EL6's own
# binutils 2.20 (used by rpm to strip the static archives) silently turns into R_X86_64_NONE: plain GOTPCREL instead
%global relaxno -Wa,-mrelax-relocations=no
export CFLAGS="%{optflags} -fPIC %{relaxno}" LDFLAGS="-Wl,-rpath,%{plib}"
cd $B/openssl-1.1.1k
# system CA store and configuration directory of EL6 (/etc/pki/tls); no SSLv3
# (build-env: glibc 2.12 has no <sys/random.h>, which the RHEL 8 patches include: an empty one is used. EL6's kernel
# has no getrandom() and the RHEL 8 seeding does not fall back by itself, so the seed source is set to /dev/urandom
# with OpenSSL's standard --with-rand-seed=devrandom option, as EL6's own OpenSSL 1.0.1e)
# glibc 2.12 exports secure_getenv() under its pre-2.17 name __secure_getenv (same function), which the patches call
mkdir -p $B/el6compat/sys; : > $B/el6compat/sys/random.h
# (the algorithm set of AlmaLinux 8's own build: its patches remove the EC2M/SM2/SM4/MDC2 code; test programs not built)
./config --prefix=%{proot} --libdir=lib64 --openssldir=/etc/pki/tls shared no-ssl3 no-ssl3-method \
  enable-camellia enable-seed enable-rfc3779 enable-cms no-mdc2 no-ec2m no-sm2 no-sm4 no-tests --with-rand-seed=devrandom \
  enable-ec_nistp_64_gcc_128 -I$B/el6compat -Dsecure_getenv=__secure_getenv -Wl,-rpath,%{plib}
make %{?_smp_mflags} depend >/dev/null; make %{?_smp_mflags}; make install_sw
cd $B/libxml2-2.9.7
./configure --prefix=%{proot} --libdir=%{plib} --without-python --with-zlib --with-lzma --disable-static
make %{?_smp_mflags}; make install
cd $B/libxslt-1.1.32
./configure --prefix=%{proot} --libdir=%{plib} --without-python --without-crypto --disable-static \
  --with-libxml-prefix=%{proot}
make %{?_smp_mflags}
cd $B/curl-7.61.1
./configure --prefix=%{proot} --libdir=%{plib} --disable-static --enable-symbol-hiding --enable-ipv6 \
  --with-ssl=%{proot} --with-ca-bundle=/etc/pki/tls/certs/ca-bundle.crt --with-gssapi=/usr --without-libidn2 \
  --without-libssh --without-libssh2 --without-nghttp2 --without-librtmp --without-libpsl --without-brotli \
  CPPFLAGS="-I%{proot}/include" LDFLAGS="$LDFLAGS -L%{plib}"
make %{?_smp_mflags}
cd $B/zlib-1.2.11
CFLAGS="%{optflags} -fPIC %{relaxno}" ./configure --static --prefix=%{proot} --libdir=%{plib}/zlib-static --includedir=%{proot}/include/zlib-static
make %{?_smp_mflags} libz.a
cd $B/postgresql-13.23
./configure --prefix=%{proot} --libdir=%{plib} --includedir=%{proot}/include/pgsql --with-openssl --with-gssapi --without-readline --without-zlib --without-icu --without-ldap --without-perl --without-python --without-tcl CPPFLAGS="-I%{proot}/include" LDFLAGS="$LDFLAGS -L%{plib}"
for d in src/include src/common src/port src/interfaces/libpq; do make -C $d %{?_smp_mflags}; done
cd $B/sqlite-src-3260000
./configure --disable-shared --enable-static --disable-tcl --disable-readline --enable-load-extension --prefix=%{proot} CFLAGS="%{optflags} -fPIC %{relaxno} $(cat CLDN_SQLITE_CFLAGS)"
make %{?_smp_mflags} libsqlite3.la
# static libffi 3.1 (EL6 has 3.0.5, PHP >= 7.4 ext/ffi needs >= 3.0.11), linked into ffi.so with its symbols hidden
# static GMP 6.1.2 (EL6 has 4.3.1, PHP >= 8.0 ext/gmp needs the GMP >= 5 API), linked into gmp.so with its symbols hidden
cd $B/gmp-6.1.2
./configure --disable-shared --enable-static --with-pic --disable-cxx --prefix=%{proot}/gmp-static --libdir=%{proot}/gmp-static/lib64
make %{?_smp_mflags}
# static libsodium 1.0.18 (EL6's rebuilt libsodium-last is 1.0.14: PHP 8.0's ext/sodium needs >= 1.0.15), symbols hidden
cd $B/libsodium-1.0.18
./configure --disable-shared --enable-static --with-pic --prefix=%{proot}/sodium-static --libdir=%{proot}/sodium-static/lib64
make %{?_smp_mflags}
cd $B/libffi-3.1
./configure --disable-shared --enable-static --with-pic --prefix=%{proot} --libdir=%{plib}/libffi-static --includedir=%{proot}/include/libffi-static
make %{?_smp_mflags}

%install
B=%{_builddir}/%{name}-%{version}
make -C $B/openssl-1.1.1k install_sw DESTDIR=%{buildroot}
for d in libxml2-2.9.7 libxslt-1.1.32 curl-7.61.1; do make -C $B/$d install DESTDIR=%{buildroot}; done
for d in src/include src/interfaces/libpq; do make -C $B/postgresql-13.23/$d install DESTDIR=%{buildroot}; done
rm -f %{buildroot}%{plib}/libpq.a %{buildroot}%{plib}/libssl.a %{buildroot}%{plib}/libcrypto.a %{buildroot}%{proot}/share/pg_service.conf.sample
rm -rf %{buildroot}%{plib}/engines-1.1 %{buildroot}%{proot}/bin
install -D -m 644 $B/sqlite-src-3260000/.libs/libsqlite3.a %{buildroot}%{plib}/sqlite-static/libsqlite3.a
install -D -m 644 $B/sqlite-src-3260000/sqlite3.h %{buildroot}%{proot}/include/sqlite-static/sqlite3.h
install -D -m 644 $B/sqlite-src-3260000/sqlite3ext.h %{buildroot}%{proot}/include/sqlite-static/sqlite3ext.h
printf 'prefix=%{proot}
libdir=%{plib}/sqlite-static
includedir=%{proot}/include/sqlite-static

Name: SQLite
Description: private static SQLite 3.26 (php-repos.clouding.io)
Version: 3.26.0
Libs: -L${libdir} -l:libsqlite3.a -ldl -lpthread -lm -Wl,--exclude-libs,libsqlite3.a
Cflags: -I${includedir}
' > %{buildroot}%{plib}/pkgconfig/sqlite3.pc
make -C $B/gmp-6.1.2 install DESTDIR=%{buildroot}
make -C $B/libsodium-1.0.18 install DESTDIR=%{buildroot}
rm -f %{buildroot}%{proot}/sodium-static/lib64/*.la
sed -i 's#^Libs: .*#Libs: -L${libdir} -l:libsodium.a -Wl,--exclude-libs,libsodium.a#' %{buildroot}%{proot}/sodium-static/lib64/pkgconfig/libsodium.pc
rm -rf %{buildroot}%{proot}/gmp-static/share %{buildroot}%{proot}/gmp-static/lib64/*.la
make -C $B/libffi-3.1 install DESTDIR=$B/ffi-root
# (libffi 3.1 installs into <libdir>/../lib64 and its own include dir: take the files wherever they landed)
FA=$(find $B/ffi-root -name libffi.a); FH=$(dirname $(find $B/ffi-root -name ffi.h)); [ -f "$FA" ] && [ -f "$FH/ffitarget.h" ]
install -D -m 644 $FA %{buildroot}%{plib}/libffi-static/libffi.a
mkdir -p %{buildroot}%{proot}/include/libffi-static; cp -p $FH/ffi.h $FH/ffitarget.h %{buildroot}%{proot}/include/libffi-static/
printf 'prefix=%{proot}
libdir=%{plib}/libffi-static
includedir=%{proot}/include/libffi-static

Name: libffi
Description: private static libffi 3.1 (php-repos.clouding.io)
Version: 3.1
Libs: -L${libdir} -l:libffi.a -Wl,--exclude-libs,libffi.a
Cflags: -I${includedir}
' > %{buildroot}%{plib}/pkgconfig/libffi.pc
install -D -m 644 $B/zlib-1.2.11/libz.a %{buildroot}%{plib}/zlib-static/libz.a
install -D -m 644 $B/zlib-1.2.11/zlib.h %{buildroot}%{proot}/include/zlib-static/zlib.h
install -D -m 644 $B/zlib-1.2.11/zconf.h %{buildroot}%{proot}/include/zlib-static/zconf.h
printf 'prefix=%{proot}
libdir=%{plib}/zlib-static
includedir=%{proot}/include/zlib-static

Name: zlib
Description: private static zlib 1.2.11 (php-repos.clouding.io)
Version: 1.2.11
Libs: -L${libdir} -l:libz.a -Wl,--exclude-libs,libz.a
Cflags: -I${includedir}
' > %{buildroot}%{plib}/pkgconfig/zlib.pc
rm -rf %{buildroot}%{plib}/*.la %{buildroot}%{proot}/share/{doc,man,gtk-doc,aclocal}
rm -rf %{buildroot}%{plib}/libxslt-plugins %{buildroot}%{plib}/cmake %{buildroot}%{plib}/xml2Conf.sh %{buildroot}%{plib}/xsltConf.sh
# pkg-config: add the RPATH so everything linked through pkg-config finds the private copies at run time
sed -i -E 's#^(Libs: .*)$#\1 -Wl,-rpath,%{plib}#' %{buildroot}%{plib}/pkgconfig/{libxml-2.0,libxslt,libexslt,libcurl,libpq,openssl,libssl,libcrypto}.pc

%files
%{plib}/libssl.so.1.1
%{plib}/libcrypto.so.1.1
%{plib}/libxml2.so.2*
%{plib}/libxslt.so.1*
%{plib}/libexslt.so.0*
%{plib}/libcurl.so.4*
%{plib}/libpq.so.5*

%files devel
%{proot}/include/openssl
%{proot}/include/libxml2
%{proot}/include/libxslt
%{proot}/include/libexslt
%{proot}/include/curl
%{proot}/include/pgsql
%{proot}/include/sqlite-static
%{proot}/include/zlib-static
%{proot}/include/libffi-static
%{plib}/libssl.so
%{plib}/libcrypto.so
%{plib}/libxml2.so
%{plib}/libxslt.so
%{plib}/libexslt.so
%{plib}/libcurl.so
%{plib}/libpq.so
%{plib}/pkgconfig/*.pc
%{plib}/zlib-static
%{plib}/sqlite-static
%{plib}/libffi-static
%{proot}/gmp-static
%{proot}/sodium-static

%changelog
* Sat Oct 24 2026 clouding.io build <soporte@clouding.io> - 1-1.cldn1
- EL6: static libsodium 1.0.18 (EPEL 8 libsodium-1.0.18-9.el8) in -devel for ext/sodium of PHP >= 8.0
- EL6: static GMP 6.1.2 (AlmaLinux 8 gmp-6.1.2-11.el8) in -devel for ext/gmp of PHP >= 8.0 (EL6 has 4.3.1)
- EL6 build-env: libraries assembled with -mrelax-relocations=no (EL6 binutils 2.20 strips the static archives)
- EL6: static libffi 3.1 (AlmaLinux 8 libffi-3.1-24.el8) in -devel for ext/ffi (EL6 has 3.0.5)
- EL6: private OpenSSL 1.1.1k, libxml2 2.9.7, libxslt 1.1.32, libcurl 7.61.1 (built against the private OpenSSL, no
  IDN: EL6 has no libidn2), libpq 13.23, static zlib 1.2.11 and SQLite 3.26.0 for PHP >= 7.4 (AlmaLinux 8 sources)
- EL6 build-env: OpenSSL built with an empty <sys/random.h> (none in glibc 2.12): random seed from /dev/urandom (--with-rand-seed=devrandom: EL6 kernels have no getrandom());
  secure_getenv() called by its glibc 2.12 name __secure_getenv

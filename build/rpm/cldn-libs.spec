# Private libxml2 / libxslt / libcurl for one Remi PHP SCL on EL7 (php-repos.clouding.io).
# EL7 ships libxml2 2.9.1 and curl 7.29, PHP >= 8.4 needs libxml2 >= 2.9.4 and libcurl >= 7.61. These copies live
# only inside the SCL tree (/opt/remi/phpXY/root/usr/lib64); the system libraries are not touched.
# Sources: AlmaLinux 8 libxml2-2.9.7-21.el8_10.10, libxslt-1.1.32-6.4.el8_10, curl-7.61.1-34.el8_10.13 and
# zlib-1.2.11-25.el8, libpq-13.23-2.el8_10 (8 of 8 patches) and sqlite-3.26.0-21.el8_10 (37 of 38, the other is ix86-only), as prepared trees (all distribution patches applied: 46 / 10 / 72 / 20 of 21, the remaining
# one is s390-only) - no further source changes. zlib is static and in -devel only: it is linked into PHP with its
# symbols hidden (libz.so.1 is used by everything, so a private shared copy would collide with the system one).
# usage: rpmbuild -ba --define "scl_php php84" cldn-libs.spec
%global sclname %{?scl_php}%{!?scl_php:php84}
%global proot   /opt/remi/%{sclname}/root/usr
%global plib    %{proot}/lib64
# private copies: never advertise them as providers of the system sonames, never require each other by soname
%global __provides_exclude_from ^%{plib}/.*$
%global __requires_exclude ^(libxml2\\.so\\.2|libxslt\\.so\\.1|libexslt\\.so\\.0|libcurl\\.so\\.4|libpq\\.so\\.5)
%global debug_package %{nil}

Name:           %{sclname}-cldn-libs
Version:        1
Release:        5%{?dist}.cldn1
Summary:        Private libxml2 2.9.7, libxslt 1.1.32, libcurl 7.61.1 and libpq 13 for %{sclname} (EL7)
License:        MIT and curl
URL:            https://php-repos.clouding.io/
Source0:        libxml2-2.9.7-21.el8_10.10-patched.tar.gz
Source1:        libxslt-1.1.32-6.4.el8_10-patched.tar.gz
Source2:        curl-7.61.1-34.el8_10.13-patched.tar.gz
Source3:        zlib-1.2.11-25.el8-patched.tar.gz
Source4:        libpq-13.23-2.el8_10-patched.tar.gz
Source5:        sqlite-3.26.0-21.el8_10-patched.tar.gz
BuildRequires:  tcl gcc make zlib-devel xz-devel openssl11-devel libidn2-devel krb5-devel
Requires:       %{sclname}-runtime
Requires:       openssl11-libs%{?_isa}

%description
Private copies of libxml2 2.9.7, libxslt/libexslt 1.1.32 and libcurl 7.61.1 (AlmaLinux 8 sources with all
security patches) installed only under %{plib} for %{sclname} on EL7, whose own libraries are too old for
PHP >= 8.4. The system libxml2, libxslt and libcurl are not replaced.

%package devel
Summary:        Headers and pkg-config files for %{name}
Requires:       %{name}%{?_isa} = %{version}-%{release}
%description devel
Headers, unversioned .so links and pkg-config files used to build %{sclname} against the private libraries.

%prep
%setup -q -c -T -a 0 -a 1 -a 2 -a 3 -a 4 -a 5

%build
# (built in a throwaway container: libxml2 is also installed to its real prefix during %%build so that libxslt
# and curl configure and link against it exactly as they will find it at run time; %%install uses DESTDIR)
B=%{_builddir}/%{name}-%{version}
export CFLAGS="%{optflags} -fPIC" LDFLAGS="-Wl,-rpath,%{plib}"
cd $B/libxml2-2.9.7
./configure --prefix=%{proot} --libdir=%{plib} --without-python --with-zlib --with-lzma --disable-static
make %{?_smp_mflags}; make install
cd $B/libxslt-1.1.32
./configure --prefix=%{proot} --libdir=%{plib} --without-python --without-crypto --disable-static \
  --with-libxml-prefix=%{proot}
make %{?_smp_mflags}
cd $B/curl-7.61.1
./configure --prefix=%{proot} --libdir=%{plib} --disable-static --enable-symbol-hiding --enable-ipv6 \
  --with-ssl --with-ca-bundle=/etc/pki/tls/certs/ca-bundle.crt --with-gssapi=/usr --with-libidn2 \
  --without-libssh --without-libssh2 --without-nghttp2 --without-librtmp --without-libpsl --without-brotli \
  CPPFLAGS="-I/usr/include/openssl11" LDFLAGS="$LDFLAGS -L/usr/lib64/openssl11"
make %{?_smp_mflags}
cd $B/zlib-1.2.11
CFLAGS="%{optflags} -fPIC" ./configure --static --prefix=%{proot} --libdir=%{plib}/zlib-static --includedir=%{proot}/include/zlib-static
make %{?_smp_mflags} libz.a
cd $B/postgresql-13.23
./configure --prefix=%{proot} --libdir=%{plib} --includedir=%{proot}/include/pgsql --with-openssl --with-gssapi --without-readline --without-zlib --without-icu --without-ldap --without-perl --without-python --without-tcl CPPFLAGS="-I/usr/include/openssl11" LDFLAGS="$LDFLAGS -L/usr/lib64/openssl11"
for d in src/include src/common src/port src/interfaces/libpq; do make -C $d %{?_smp_mflags}; done
# static SQLite (Red Hat compile options of the AlmaLinux 8 package, saved in CLDN_SQLITE_CFLAGS)
cd $B/sqlite-src-3260000
./configure --disable-shared --enable-static --disable-tcl --disable-readline --enable-load-extension --prefix=%{proot} CFLAGS="%{optflags} -fPIC $(cat CLDN_SQLITE_CFLAGS)"
make %{?_smp_mflags} libsqlite3.la

%install
B=%{_builddir}/%{name}-%{version}
for d in libxml2-2.9.7 libxslt-1.1.32 curl-7.61.1; do make -C $B/$d install DESTDIR=%{buildroot}; done
for d in src/include src/interfaces/libpq; do make -C $B/postgresql-13.23/$d install DESTDIR=%{buildroot}; done
rm -f %{buildroot}%{plib}/libpq.a %{buildroot}%{proot}/share/pg_service.conf.sample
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
rm -rf %{buildroot}%{plib}/*.la %{buildroot}%{proot}/share/{doc,man,gtk-doc,aclocal} %{buildroot}%{proot}/bin
rm -rf %{buildroot}%{plib}/libxslt-plugins %{buildroot}%{plib}/cmake %{buildroot}%{plib}/xml2Conf.sh %{buildroot}%{plib}/xsltConf.sh
# pkg-config: add the RPATH so everything linked through pkg-config finds the private copies at run time
sed -i -E 's#^(Libs: .*)$#\1 -Wl,-rpath,%{plib}#' %{buildroot}%{plib}/pkgconfig/{libxml-2.0,libxslt,libexslt,libcurl,libpq}.pc

%files
%{plib}/libxml2.so.2*
%{plib}/libxslt.so.1*
%{plib}/libexslt.so.0*
%{plib}/libcurl.so.4*
%{plib}/libpq.so.5*

%files devel
%{proot}/include/libxml2
%{proot}/include/libxslt
%{proot}/include/libexslt
%{proot}/include/curl
%{plib}/libxml2.so
%{plib}/libxslt.so
%{plib}/libexslt.so
%{plib}/libcurl.so
%{plib}/libpq.so
%{plib}/pkgconfig/libpq.pc
%{proot}/include/pgsql
%{plib}/pkgconfig/libxml-2.0.pc
%{plib}/pkgconfig/libxslt.pc
%{plib}/pkgconfig/libexslt.pc
%{plib}/pkgconfig/libcurl.pc
%{plib}/pkgconfig/zlib.pc
%{plib}/zlib-static
%{plib}/pkgconfig/sqlite3.pc
%{plib}/sqlite-static
%{proot}/include/sqlite-static
%{proot}/include/zlib-static

%changelog
* Sat Oct 24 2026 clouding.io build <soporte@clouding.io> - 1-5.cldn1
- rebuild: maintainer/changelog address soporte@clouding.io

* Fri Oct 23 2026 clouding.io build <soporte@clouding.io> - 1-4.cldn1
- add private static SQLite 3.26.0 (AlmaLinux 8 sqlite-3.26.0-21.el8_10) in -devel for PHP >= 8.4 pdo_sqlite (EL7 has 3.7.17)

* Fri Oct 23 2026 clouding.io build <soporte@clouding.io> - 1-3.cldn1
- add private libpq 13.23 (AlmaLinux 8 libpq-13.23-2.el8_10) for PHP >= 8.4 pgsql/pdo_pgsql (EL7 has 9.2)

* Fri Oct 23 2026 clouding.io build <soporte@clouding.io> - 1-2.cldn1
- add private static zlib 1.2.11 (AlmaLinux 8 zlib-1.2.11-25.el8) in -devel for PHP >= 8.4 (EL7 has 1.2.7)

* Fri Oct 23 2026 clouding.io build <soporte@clouding.io> - 1-1.cldn1
- private libxml2 2.9.7, libxslt 1.1.32, libcurl 7.61.1 (AlmaLinux 8 patched sources) for PHP >= 8.4 on EL7

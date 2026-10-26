# Private libxml2 / libxslt for one Remi PHP SCL < 7.4 on Fedora >= 45 (php-repos.clouding.io).
# Fedora 45 ships libxml2 2.15, whose API (no ATTRIBUTE_UNUSED, changed output buffer callbacks) PHP < 7.4 does not
# build against. These copies live only inside the SCL tree (/opt/remi/phpXY/root/usr/lib64, RPATH); the system
# libxml2 (libxml2.so.16) and libxslt are not touched.
# Sources: AlmaLinux 8 libxml2-2.9.7-21.el8_10.10 and libxslt-1.1.32-6.4.el8_10, as prepared trees (all distribution
# patches applied, the same trees as EL6/EL7's cldn-libs) - no further source changes.
# usage: rpmbuild -ba --define "scl_php php73" cldn-libs-fc.spec
%global sclname %{?scl_php}%{!?scl_php:php73}
%global proot   /opt/remi/%{sclname}/root/usr
%global plib    %{proot}/lib64
# private copies: never advertise them as providers of system sonames, never require each other by soname
%global __provides_exclude_from ^%{plib}/.*$
%global __requires_exclude ^(libxml2\\.so\\.2|libxslt\\.so\\.1|libexslt\\.so\\.0)
%global debug_package %{nil}

Name:           %{sclname}-cldn-libs
Version:        1
Release:        1%{?dist}.cldn1
Summary:        Private libxml2 2.9.7 and libxslt 1.1.32 for %{sclname} (Fedora)
License:        MIT
URL:            https://php-repos.clouding.io/
Source0:        libxml2-2.9.7-21.el8_10.10-patched.tar.gz
Source1:        libxslt-1.1.32-6.4.el8_10-patched.tar.gz
BuildRequires:  gcc make zlib-devel xz-devel
Requires:       %{sclname}-runtime

%description
Private copies of libxml2 2.9.7 and libxslt/libexslt 1.1.32 (AlmaLinux 8 sources with all security patches)
installed only under %{plib} for %{sclname} on Fedora, whose own libxml2 2.15 is not supported by PHP < 7.4.
The system libxml2 and libxslt are not replaced.

%package devel
Summary:        Headers, config scripts and pkg-config files for %{name}
Requires:       %{name}%{?_isa} = %{version}-%{release}
%description devel
Headers, xml2-config/xslt-config, unversioned .so links and pkg-config files used to build %{sclname} against
the private libraries.

%prep
%setup -q -c -T -a 0 -a 1

%build
# (built in a throwaway container: libxml2 is also installed to its real prefix during %%build so that libxslt
# configures and links against it exactly as it will find it at run time; %%install uses DESTDIR)
B=%{_builddir}/%{name}-%{version}
# build-env (documented): GCC >= 15 defaults to C23 and makes old-style C an error: these 2017 sources are built as
# GNU C17 with those diagnostics kept as warnings (as for PHP < 7.4 itself)
export CFLAGS="%{optflags} -fPIC -std=gnu17 -Wno-error=incompatible-pointer-types -Wno-error=int-conversion -Wno-error=implicit-function-declaration -Wno-error=implicit-int" LDFLAGS="-Wl,-rpath,%{plib}"
cd $B/libxml2-2.9.7
./configure --prefix=%{proot} --libdir=%{plib} --without-python --with-zlib --with-lzma --disable-static
make %{?_smp_mflags}; make install
cd $B/libxslt-1.1.32
./configure --prefix=%{proot} --libdir=%{plib} --without-python --without-crypto --disable-static \
  --with-libxml-prefix=%{proot}
make %{?_smp_mflags}

%install
B=%{_builddir}/%{name}-%{version}
# (the libraries' RUNPATH is their own directory, so libxslt/libexslt find this private libxml2 and not the system one;
# Fedora's check-rpaths reports that as 0x0002, accepted here for this package only)
export QA_RPATHS=0x0002
for d in libxml2-2.9.7 libxslt-1.1.32; do make -C $B/$d install DESTDIR=%{buildroot}; done
rm -rf %{buildroot}%{plib}/*.la %{buildroot}%{proot}/share
rm -f %{buildroot}%{proot}/bin/{xmllint,xmlcatalog,xsltproc}
rm -rf %{buildroot}%{plib}/libxslt-plugins %{buildroot}%{plib}/cmake %{buildroot}%{plib}/xml2Conf.sh %{buildroot}%{plib}/xsltConf.sh
# pkg-config and the config scripts: add the RPATH so everything linked through them finds the private copies
sed -i -E 's#^(Libs: .*)$#\1 -Wl,-rpath,%{plib}#' %{buildroot}%{plib}/pkgconfig/{libxml-2.0,libxslt,libexslt}.pc
# (the private libraries must not depend on the system libxml2)
for f in %{buildroot}%{plib}/lib*.so.*; do [ -L $f ] || ! readelf -d $f | grep -q 'libxml2\.so\.16'; done

%files
%{plib}/libxml2.so.2*
%{plib}/libxslt.so.1*
%{plib}/libexslt.so.0*

%files devel
%{proot}/bin/xml2-config
%{proot}/bin/xslt-config
%{proot}/include/libxml2
%{proot}/include/libxslt
%{proot}/include/libexslt
%{plib}/libxml2.so
%{plib}/libxslt.so
%{plib}/libexslt.so
%{plib}/pkgconfig/libxml-2.0.pc
%{plib}/pkgconfig/libxslt.pc
%{plib}/pkgconfig/libexslt.pc

%changelog
* Sun Oct 25 2026 clouding.io build <soporte@clouding.io> - 1-1.cldn1
- private libxml2 2.9.7, libxslt 1.1.32 (AlmaLinux 8 patched sources) for PHP < 7.4 on Fedora >= 45 (libxml2 2.15)

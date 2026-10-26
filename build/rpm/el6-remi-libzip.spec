# EL6: Fedora's libzip 1.11.4 source (libzip-1.11.4-3.fc44.src.rpm, tarball unchanged), built with Fedora's own feature
# options and installed privately in Remi's remi-libzip layout (/opt/remi/libzip, libzip.so.5) so that php56-php-pecl-zip
# (built with %vendeur remi) uses it. EL6's own libzip 0.9 is not touched. (php-repos.clouding.io)
%global pdir /opt/remi/libzip
%global debug_package %{nil}
Name:           remi-libzip
Version:        1.11.4
Release:        1%{?dist}.cldn1
Summary:        libzip %{version}, private copy under %{pdir}
License:        BSD
URL:            https://libzip.org/
Source0:        libzip-%{version}.tar.xz
BuildRequires:  gcc zlib-devel bzip2-devel openssl-devel libzstd-devel >= 1.3.6

%description
libzip %{version} (Fedora's libzip-1.11.4-3.fc44 source), installed only under %{pdir} for the PHP zip extension
of the php-repos.clouding.io PHP packages on EL6. The system libzip is not replaced.

%package devel
Summary:        Headers and pkg-config file for %{name}
Requires:       %{name}%{?_isa} = %{version}-%{release}
%description devel
Headers, unversioned library link, pkg-config and CMake files for building against %{name}.

%prep
%setup -q -n libzip-%{version}

%build
mkdir build && cd build
# CMake >= 3.10 is required; EL6 has none: CMAKE points at the build-only CMake bootstrapped in the build container
${CMAKE:-cmake} .. -DCMAKE_INSTALL_PREFIX=%{pdir} -DCMAKE_INSTALL_LIBDIR=lib64 -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_C_FLAGS="%{optflags}" -DCMAKE_INSTALL_RPATH=%{pdir}/lib64 \
  -DENABLE_COMMONCRYPTO:BOOL=OFF -DENABLE_GNUTLS:BOOL=OFF -DENABLE_MBEDTLS:BOOL=OFF -DENABLE_OPENSSL:BOOL=ON \
  -DENABLE_WINDOWS_CRYPTO:BOOL=OFF -DENABLE_BZIP2:BOOL=ON -DENABLE_LZMA:BOOL=OFF -DENABLE_ZSTD:BOOL=ON \
  -DBUILD_TOOLS:BOOL=OFF -DBUILD_REGRESS:BOOL=OFF -DBUILD_EXAMPLES:BOOL=OFF -DBUILD_DOC:BOOL=OFF
make %{?_smp_mflags}

%install
cd build && make install DESTDIR=%{buildroot}
install -D -m 644 ../LICENSE %{buildroot}%{pdir}/share/licenses/%{name}/LICENSE

%files
%dir %{pdir}
%dir %{pdir}/lib64
%{pdir}/lib64/libzip.so.5*
%{pdir}/share

%files devel
%{pdir}/include
%{pdir}/lib64/libzip.so
%{pdir}/lib64/pkgconfig/libzip.pc
%{pdir}/lib64/cmake/libzip

%changelog
* Sat Oct 24 2026 clouding.io build <soporte@clouding.io> - 1.11.4-1.cldn1
- EL6 private build of Fedora's libzip 1.11.4 (libzip-1.11.4-3.fc44 tarball, Fedora's feature options) in Remi's
  remi-libzip layout; tools, regression tests and docs not built
- EL6 build-env: compiled with devtoolset-9 GCC 9 (EL6 GCC 4.4 lacks deprecated("msg") attributes)
- EL6 build-env: no LZMA/XZ zip entries (EL6 liblzma 4.999.9 < 5.2 required); deflate, bzip2, zstd and AES (OpenSSL) supported

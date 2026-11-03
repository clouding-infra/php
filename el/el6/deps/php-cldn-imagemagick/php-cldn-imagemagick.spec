# Private ImageMagick 6 for the imagick PHP extension packages of php-repos.clouding.io (EL6 - EL10, Fedora).
# Same sources as the Debian/Ubuntu php-cldn-imagemagick: Debian 12's security-maintained ImageMagick 6.9.11.60
# (upstream tarball and every Debian patch of 8:6.9.11.60+dfsg-1.6+deb12u14, applied in series order, unchanged) plus our
# cldn-mat-utc-time.patch and cldn-mogrify-set-profile.patch. Q16, no HDRI, shared libraries only, no programs, no Perl/X11/Magick++, coders linked in.
# Installed only under /usr/lib64/php-cldn/imagemagick and found through the RPATH of our imagick packages: not registered with the dynamic
# linker, and its sonames are not advertised, so it never stands in for (or replaces) a system ImageMagick.
%global cldnprefix /usr/lib64/php-cldn/imagemagick
%global debug_package %{nil}
%global debver  6.9.11.60+dfsg-1.6+deb12u14
# rpm >= 4.9
%global __provides_exclude_from ^%{cldnprefix}/.*$
%global __requires_exclude ^libMagick(Core|Wand)-6\\.Q16\\.so.*$
# rpm 4.8 (EL6)
%{?filter_setup:
%filter_provides_in %{cldnprefix}
%filter_from_requires /^libMagick\(Core\|Wand\)-6\.Q16\.so/d
# (the filter above also drops -devel's pkgconfig() provides on rpm 4.8: drop its matching internal requirements too)
%filter_from_requires /^pkgconfig(\(MagickCore\|MagickWand\|Wand\|ImageMagick\)/d
%filter_setup
}

Name:           php-cldn-imagemagick
Version:        6.9.11.60
Release:        1.deb12u14%{?dist}.cldn1
Summary:        Private ImageMagick 6 for the php-repos.clouding.io PHP imagick packages
License:        ImageMagick
URL:            https://php-repos.clouding.io/
Source0:        imagemagick_6.9.11.60+dfsg.orig.tar.xz
Source1:        imagemagick_%{debver}.debian.tar.xz
Source2:        cldn-mat-utc-time.patch
Source3:        cldn-mogrify-set-profile.patch
Source4:        cldn-jpeg-turbo3.patch
# EL6 only: AlmaLinux 8 libtiff-4.0.9-39.el8_10 (all its patches applied), built static into this ImageMagick
Source5:        libtiff-4.0.9-39.el8_10-patched.tar.gz

BuildRequires:  gcc make pkgconfig patch xz zlib-devel bzip2-devel xz-devel libpng-devel libtiff-devel freetype-devel fontconfig-devel libxml2-devel
%if 0%{?rhel} == 6
BuildRequires:  libjpeg-turbo-devel lcms2-devel
%else
BuildRequires:  libjpeg-turbo-devel lcms2-devel libwebp-devel
%endif

%description
Debian 12's security-maintained ImageMagick 6.9.11.60 (all Debian patches) installed only under %{cldnprefix}
for the imagick PHP extension packages of php-repos.clouding.io, which find it through their RPATH.
It is not registered with the dynamic linker, installs no programs and does not replace any
ImageMagick of the system.

%package devel
Summary:        Build files for the private ImageMagick of the php-repos.clouding.io PHP packages
Requires:       %{name}%{?_isa} = %{version}-%{release}

%description devel
Headers, pkg-config files and MagickWand-config for building PHP extensions against
php-cldn-imagemagick (used only to build those packages).

%prep
%setup -q -n ImageMagick-6.9.11-60
mkdir -p ../deb && tar xJf %{SOURCE1} -C ../deb
for p in $(grep -v '^#' ../deb/debian/patches/series); do patch -p1 -s < ../deb/debian/patches/$p; done
patch -p1 -s < %{SOURCE2}
patch -p1 -s < %{SOURCE3}
patch -p1 -s < %{SOURCE4}

%build
%if 0%{?rhel} == 6
# EL6's libtiff 3.9 lacks the libtiff 4 API of ImageMagick 6.9.11's TIFF coder: a private static libtiff 4.0.9
# (AlmaLinux 8 libtiff-4.0.9-39.el8_10, all its security patches) linked into this ImageMagick, symbols not exported
T=$PWD/../cldn-tiff; rm -rf ../tiff-4.0.9 && tar xzf %{SOURCE5} -C ..
(cd ../tiff-4.0.9 && CFLAGS="-O2 -fPIC -g -std=gnu99" ./configure --prefix=$T --disable-shared --enable-static --disable-cxx --disable-jbig --disable-lzma --disable-zstd --disable-webp && make %{?_smp_mflags} && make install)
export PKG_CONFIG_PATH=$T/lib/pkgconfig CPPFLAGS="-I$T/include" LDFLAGS_TIFF="-L$T/lib -Wl,--exclude-libs,libtiff.a"
%endif
%if 0%{?rhel} == 6
# glibc 2.12: clock_gettime() is in librt
export LIBS="-lrt"
%endif
export CFLAGS="%{optflags}" CXXFLAGS="%{optflags}" LDFLAGS="%{?__global_ldflags} ${LDFLAGS_TIFF} -Wl,-rpath,%{cldnprefix}/lib"
./configure --prefix=%{cldnprefix} --exec-prefix=%{cldnprefix} --libdir=%{cldnprefix}/lib --includedir=%{cldnprefix}/include --bindir=%{cldnprefix}/bin \
  --sysconfdir=%{cldnprefix}/etc --datarootdir=%{cldnprefix}/share --mandir=%{cldnprefix}/share/man --docdir=%{cldnprefix}/share/doc \
  --with-quantum-depth=16 --disable-hdri --enable-shared --disable-static --without-modules --disable-openmp --disable-docs \
  --without-perl --without-x --without-magick-plus-plus --without-gslib --without-djvu --without-wmf \
  --without-openexr --without-heic --without-raw --without-rsvg --without-pango --without-fftw --without-lqr \
  --with-fontconfig --with-freetype --with-jpeg --with-png --with-tiff --with-lcms --with-zlib --with-bzlib --with-lzma --with-xml
make %{?_smp_mflags}

%install
make install DESTDIR=%{buildroot}
rm -rf %{buildroot}%{cldnprefix}/share/doc %{buildroot}%{cldnprefix}/share/man %{buildroot}%{cldnprefix}/lib/*.la %{buildroot}%{cldnprefix}/lib/perl5
find %{buildroot}%{cldnprefix}/bin -type f ! -name '*-config' -delete

%files
%{cldnprefix}/lib/libMagickCore-6.Q16.so.*
%{cldnprefix}/lib/libMagickWand-6.Q16.so.*
%{cldnprefix}/lib/ImageMagick-6.9.11
%{cldnprefix}/etc
%{cldnprefix}/share/ImageMagick-6

%files devel
%{cldnprefix}/include
%{cldnprefix}/lib/libMagickCore-6.Q16.so
%{cldnprefix}/lib/libMagickWand-6.Q16.so
%{cldnprefix}/lib/pkgconfig
%{cldnprefix}/bin

%changelog
* Mon Oct 26 2026 clouding.io build <soporte@clouding.io> - 6.9.11.60-1.deb12u14.cldn1
- Private ImageMagick 6 for the imagick PHP packages of php-repos.clouding.io: Debian 12's
  imagemagick 8:6.9.11.60+dfsg-1.6+deb12u14 (upstream tarball and all Debian patches, unchanged)
  plus cldn-mat-utc-time.patch (GetMagickUTCTime() for Debian's coder-mat-6.9.13.59 backport) and
  cldn-mogrify-set-profile.patch (MogrifyImage passed Image** to SetImageProfile, as in upstream 6.9.13) and
  cldn-jpeg-turbo3.patch (libjpeg-turbo 3 has no lossless jpeg_decompress_struct.process field),
  installed under /usr/lib64/php-cldn/imagemagick, used only through the RPATH of those packages.
- EL6 only: TIFF coder linked against a private static libtiff 4.0.9 (AlmaLinux 8 libtiff-4.0.9-39.el8_10,
  all its patches; EL6's libtiff 3.9 lacks the libtiff 4 API); the system libtiff is not used or replaced

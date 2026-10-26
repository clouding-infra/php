#!/bin/bash
# Sourced by build-scl-el7-8x.sh inside centos:7 for PHP >= 8.4 (Remi never built these for EL7).
# Build-env adaptations (documented in the package %changelog), no PHP source changes:
#  - bundled PCRE2 (EL7 pcre2 10.23 < 10.30), PHP's own crypt (no libxcrypt), no qdbm DBA backend
#  - ICU from Remi's EL7 libicu73 (PHP 8.4 needs ICU >= 57; Remi's spec asks for 74 to match his newer releases)
#  - OpenSSL 1.1.1 from EPEL (openssl11; PHP 8.4 needs >= 1.1.1, EL7 has 1.0.2)
#  - httpd-filesystem is part of httpd on EL7; odbc.pc generated for unixODBC 2.3.1
S=$1
sed -i -E 's/^(BuildRequires: pkgconfig\(icu-(i18n|io|uc)\) +)>= 74$/\1>= 73/' $S
sed -i -E 's/^(BuildRequires|Requires\(pre\)|Requires): +httpd-filesystem( >= [0-9.]+)?$/\1: httpd/' $S
sed -i -E 's/^(BuildRequires: openssl-devel) >= 1\.0\.2$/\1 >= 1.0.2\nBuildRequires: openssl11-devel/' $S
sed -i -E 's/^BuildRequires: pkgconfig\(odbc\)$/BuildRequires: unixODBC-devel/' $S   # odbc.pc is generated below, not packaged
grep -nE 'icu-(i18n|io|uc)|^(BuildRequires|Requires\(pre\)|Requires): +httpd|openssl11' $S | sed 's/^/  el7-8x spec: /'
! grep -q 'httpd-filesystem' $S
yum -y -q install openssl11-devel libicu73-devel unixODBC-devel
if ! pkg-config --exists odbc; then
  UV=$(rpm -q --qf '%{VERSION}' unixODBC-devel)
  printf 'prefix=/usr\nexec_prefix=${prefix}\nlibdir=${exec_prefix}/lib64\nincludedir=${prefix}/include\n\nName: odbc\nDescription: unixODBC (generated for the build by php-repos.clouding.io)\nVersion: %s\nLibs: -L${libdir} -lodbc\nCflags: -I${includedir}\n' "$UV" > /usr/lib64/pkgconfig/odbc.pc
  echo "  el7-8x: generated odbc.pc for unixODBC $UV"
fi
# OpenSSL 1.1.1 headers/libs first (openssl11 installs them under its own include/lib dirs)
# (the SCL spec resets PKG_CONFIG_PATH: generated .pc files point at the OpenSSL 1.1.1 headers/libraries only)
yum -y -q install openssl11-devel   # (the .pc override itself runs after builddep, in the main script)
pkg-config --modversion openssl icu-i18n | sed 's/^/  el7-8x pkg-config: /'
# %bcond_without X is turned off by defining %_without_X; a system macros file is read by both rpmbuild and
# yum-builddep (which has no --without option)
# (no firebird: PHP >= 8.4 pdo_firebird needs Firebird >= 3.0, EL7 has none - as for Ubuntu xenial)
printf '%%_without_libpcre 1\n%%_without_libxcrypt 1\n%%_without_qdbm 1\n%%_without_firebird 1\n' > /etc/rpm/macros.zz-cldn-el7-8x
sed 's/^/  el7-8x macro: /' /etc/rpm/macros.zz-cldn-el7-8x
EL7_8X_WITHOUT=''
# private libxml2/libxslt/libcurl (php$V-cldn-libs): every package that links them must
# require that package explicitly (it intentionally does not provide the system sonames)
grep -q '^%package common$' $S
sed -i -E 's/^(%package common)$/\1\nRequires: %{?scl_prefix}cldn-libs%{?_isa}/' $S
sed -i -E '0,/^BuildRequires: /s//BuildRequires: %{?scl_prefix}cldn-libs-devel\nBuildRequires: /' $S
grep -nE 'cldn-libs' $S | sed 's/^/  el7-8x spec: /'
# the private sonames are satisfied by php$V-cldn-libs, not by system packages
printf '%%__requires_exclude ^(libxml2\.so\.2|libxslt\.so\.1|libexslt\.so\.0|libcurl\.so\.4|libpq\.so\.5)\n' >> /etc/rpm/macros.zz-cldn-el7-8x

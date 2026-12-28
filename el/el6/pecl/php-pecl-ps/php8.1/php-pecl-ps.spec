# remirepo spec file for php-pecl-ps
#
# SPDX-FileCopyrightText:  Copyright 2021-2026 Remi Collet
# SPDX-License-Identifier: CECILL-2.1
# http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt
#
# Please, preserve the changelog entries
#
%{?scl:%scl_package php-pecl-ps}

%bcond_without      tests

%global with_zts    0%{!?_without_zts:%{?__ztsphp:1}}
%global pecl_name   ps
# After 20-gd.ini
%global ini_name    40-%{pecl_name}.ini
%global _configure  ../configure

# Github forge
%global gh_vend     steinm
%global gh_proj     %{pecl_name}
%global forgeurl    https://github.com/%{gh_vend}/%{gh_proj}
%global tag         RELEASE_1_4_4

Name:           %{?scl_prefix}php-pecl-ps
Summary:        An extension to create PostScript files
License:        PHP-3.01
Version:        1.4.4
Release:        3.1%{?dist}.cldn2
# forgemeta disabled on el6
URL:            %{forgeurl}
Source0:        ps-RELEASE_1_4_4.tar.gz
Patch0:         11.patch
Patch1:         pecl-ps-1.4.4-fix-delete-uaf.patch

BuildRequires:  make
BuildRequires:  %{?dtsprefix}gcc
BuildRequires:  %{?scl_prefix}php-devel >= 7.0
BuildRequires:  %{?scl_prefix}php-gd
BuildRequires:  pkgconfig(gdlib) >= 2.1.1
BuildRequires:  pkgconfig(libps)

Requires:       %{?scl_prefix}php(zend-abi) = %{php_zend_api}
Requires:       %{?scl_prefix}php(api) = %{php_core_api}
Requires:       %{?scl_prefix}php-gd%{?_isa}

Provides:       %{?scl_prefix}php-%{pecl_name}               = %{version}
Provides:       %{?scl_prefix}php-%{pecl_name}%{?_isa}       = %{version}
Provides:       %{?scl_prefix}php-pecl(%{pecl_name})         = %{version}
Provides:       %{?scl_prefix}php-pecl(%{pecl_name})%{?_isa} = %{version}


%description
Ps is an extension similar to the pdf extension but for creating PostScript
files. Its api is modelled after the pdf extension.

Package built for PHP %(%{__php} -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')%{?scl: as Software Collection (%{scl} by %{?scl_vendor}%{!?scl_vendor:rh})}.


%prep
%setup -q -n ps-RELEASE_1_4_4
%patch0 -p1 -b .pr11
%patch1 -p1

# Check version
extver=$(sed -n '/#define PHP_PS_VERSION/{s/.* "//;s/".*$//;p}' php_ps.h)
if test "x${extver}" != "x%{version}"; then
   : Error: Upstream version is ${extver}, expecting %{version}.
   exit 1
fi

mkdir NTS
%if %{with_zts}
mkdir ZTS
%endif

# Create the config file
cat > %{ini_name} << 'EOF'
; Enable %{pecl_name} extension module
extension=%{pecl_name}.so
EOF


%build
%{?dtsenable}

%{__phpize}

cd NTS
%configure \
  --with-ps \
  --enable-gd \
  --with-php-config=%{__phpconfig}
make %{?_smp_mflags}

%{__php} --no-php-ini \
    --define extension=gd.so \
    --define extension=modules/%{pecl_name}.so \
    --ri %{pecl_name}

%{__php} --no-php-ini \
    --define extension=gd.so \
    --define extension=modules/%{pecl_name}.so \
    --re %{pecl_name} >../REFLECTION

%if %{with_zts}
cd ../ZTS
%configure \
  --with-ps \
  --enable-gd \
  --with-php-config=%{__ztsphpconfig}
make %{?_smp_mflags}
%endif


%install
%{?dtsenable}

make -C NTS install-modules INSTALL_ROOT=%{buildroot}

# Drop in the bit of configuration
install -D -m 644 %{ini_name} %{buildroot}%{php_inidir}/%{ini_name}

%if %{with_zts}
make -C ZTS install-modules INSTALL_ROOT=%{buildroot}
install -D -m 644 %{ini_name} %{buildroot}%{php_ztsinidir}/%{ini_name}
%endif



%check
OPT="-n"
OPT="$OPT -d extension=gd.so"

: Minimal load test for NTS extension
%{__php} $OPT \
    --define extension=NTS/modules/%{pecl_name}.so \
    --modules | grep %{pecl_name}

%if %{with tests}
: Upstream test suite for NTS extension
TEST_PHP_EXECUTABLE=%{__php} \
TEST_PHP_ARGS="$OPT -d extension=$PWD/NTS/modules/%{pecl_name}.so" \
%{__php} -n run-tests.php -q --show-diff
%endif


%if %{with_zts}
: Minimal load test for ZTS extension
%{__ztsphp} $OPT \
    --define extension=ZTS/modules/%{pecl_name}.so \
    --modules | grep %{pecl_name}
%endif


%files
%doc LICENSE
%doc CREDITS
%doc REFLECTION
%doc examples

%config(noreplace) %{php_inidir}/%{ini_name}
%{php_extdir}/%{pecl_name}.so

%if %{with_zts}
%config(noreplace) %{php_ztsinidir}/%{ini_name}
%{php_ztsextdir}/%{pecl_name}.so
%endif


%changelog
* Wed Dec 23 2026 clouding.io <soporte@clouding.io> - 1.4.4-3.1.el6.cldn2
- Fix ps_delete() use-after-free on PHP 7/8 (pecl-ps-1.4.4-fix-delete-uaf.patch)

* Fri Sep 11 2026 Remi Collet <remi@remirepo.net> - 1.4.4-3
- re-license spec file to CECILL-2.1
- drop pear/pecl dependency
- sources from github
- fix build with PHP 8.6.0beta3 using patch from
  https://github.com/steinm/ps/pull/11

* Fri Sep  1 2023 Remi Collet <remi@remirepo.net> - 1.4.4-2
- build out of sources tree

* Thu Sep 30 2021 Remi Collet <remi@remirepo.net> - 1.4.4-1
- update to 1.4.4
- drop patches merged upstream

* Tue Sep 28 2021 Remi Collet <remi@remirepo.net> - 1.4.3-2
- test build for
- https://github.com/steinm/ps/pull/5 retrieve GD class entry
- https://github.com/steinm/ps/pull/6 fix for PHP 7
- https://github.com/steinm/ps/pull/7 use pkg-config

* Tue Sep 28 2021 Remi Collet <remi@remirepo.net> - 1.4.3-1
- update to 1.4.3
- add REFLECTION file to package documentation
- License is PHP
- Enable GD support with PHP 8 only

* Sun Sep 26 2021 Remi Collet <remi@remirepo.net> - 1.4.2-1
- new package
- open https://github.com/steinm/ps/pull/2 cleanup
- open https://github.com/steinm/ps/issues/1 broken build with gd
- open https://github.com/steinm/ps/issues/3 missing LICENSE file

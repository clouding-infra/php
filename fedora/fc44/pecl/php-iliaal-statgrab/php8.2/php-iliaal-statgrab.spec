# remirepo spec file for php-iliaal-statgrab
#
# SPDX-FileCopyrightText:  Copyright 2026 Remi Collet
# SPDX-License-Identifier: CECILL-2.1
# http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt
#
# Please, preserve the changelog entries
#
%if 0%{?scl:1}
%scl_package        php-iliaal-statgrab
%else
%global pkg_name    %{name}
%endif

%bcond_without      tests

%global gh_owner    iliaal
%global gh_project  statgrab
%global ext_name    statgrab
%global pie_vend    %{gh_owner}
%global pie_proj    %{gh_project}
%global ini_name    40-%{ext_name}.ini
%global forgeurl    https://github.com/%{gh_owner}/%{gh_project}
%global tag         %{version}
# for EL-8 to avoid TAG usage
%global archivename %{gh_project}-%{tag}

Name:          %{?scl_prefix}php-%{pie_vend}-%{pie_proj}
Summary:       PHP extension wrapping libstatgrab
License:       PHP-3.01
Version:       2.3.2
Release:        1.1%{?dist}.cldn1
%forgemeta
URL:            %{forgeurl}
Source0:        %{forgesource}
Patch0:         statgrab-2.3.2-defer-sg-init-post-fork.patch


BuildRequires: %{?dtsprefix}gcc
BuildRequires: %{?scl_prefix}php-devel >= 8.0

Requires:      %{?scl_prefix}php(zend-abi) = %{php_zend_api}
Requires:      %{?scl_prefix}php(api) = %{php_core_api}

# Extension
Provides:       %{?scl_prefix}php-%{ext_name}                  = %{version}
Provides:       %{?scl_prefix}php-%{ext_name}%{?_isa}          = %{version}
# PECL
Obsoletes:      %{?scl_prefix}php-pecl-%{ext_name}             < 2
Provides:       %{?scl_prefix}php-pecl-%{ext_name}             = %{version}
Provides:       %{?scl_prefix}php-pecl-%{ext_name}%{?_isa}     = %{version}
# PIE
Provides:       %{?scl_prefix}php-pie(%{pie_vend}/%{pie_proj}) = %{version}


%description
A native PHP extension wrapping libstatgrab, the cross-platform
system-statistics library. CPU, memory, disk I/O, filesystems,
network interfaces, processes, users.

Package built for PHP %(%{__php} -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')%{?scl: as Software Collection (%{scl} by %{?scl_vendor}%{!?scl_vendor:rh})}.


%prep
%forgesetup
%patch -P0 -p1

# keep bundled vendor/libstatgrab (built without log4cplus to avoid fork deadlock)

# Sanity check, really often broken
extver=$(sed -n '/#define PHP_STATGRAB_VERSION/{s/.* "//;s/".*$//;p}' php_statgrab.h)
if test "x${extver}" != "x%{version}"; then
   : Error: Upstream extension version is ${extver}, expecting %{version}.
   exit 1
fi

# Drop in the bit of configuration
cat << 'EOF' | tee %{ini_name}
; Enable '%{summary}' extension module
extension = %{ext_name}
EOF


%build
%{?dtsenable}

%{__phpize}
sed -e 's/INSTALL_ROOT/DESTDIR/' -i build/Makefile.global

(cd vendor/libstatgrab &&   autoreconf -fiv &&   ./configure --enable-static --disable-shared --without-ncurses --disable-logging --with-pic &&   %make_build -C src/libstatgrab)
%configure     --with-php-config=%{__phpconfig}     --with-libdir=%{_lib}     --with-statgrab=bundled

%make_build


%install
%{?dtsenable}

# Install the NTS stuff
%make_install
install -D -m 644 %{ini_name} %{buildroot}%{php_inidir}/%{ini_name}


%check
: Minimal load test for NTS extension
%{__php} --no-php-ini \
    --define extension=%{buildroot}%{php_extdir}/%{ext_name}.so \
    --modules | grep '^%{ext_name}$'

%if %{with tests}
# erratic result
rm tests/014-process-sort.phpt
%ifarch aarch64
# using log4cplus
rm tests/009-fs.phpt
rm tests/016-oo-class.phpt
rm tests/023-tier-c-constants.phpt
%endif

: Upstream test suite  for NTS extension
TEST_PHP_ARGS="-n -d extension=%{buildroot}%{php_extdir}/%{ext_name}.so" \
%{__php} -n run-tests.php --show-diff %{?_smp_mflags}
%endif


%files
%license LICENSE
%doc composer.json
%doc CREDITS
%doc *.md

%config(noreplace) %{php_inidir}/%{ini_name}
%{php_extdir}/%{ext_name}.so



%changelog
* Thu Dec 24 2026 clouding.io <soporte@clouding.io> - 2.3.2-1.1
- Link bundled vendor/libstatgrab without log4cplus and defer sg_init(1) to post-fork RINIT to fix php-fpm SIGTERM deadlock in futex_wait_queue

* Fri Nov 20 2026 Remi Collet <remi@remirepo.net> - 2.3.2-1
- update to 2.3.2

* Wed Nov 11 2026 Remi Collet <remi@remirepo.net - 2.3.1-2
- Rebuild for PHP 8.6.0RC6 (final API)

* Wed Oct 14 2026 Remi Collet <remi@remirepo.net> - 2.3.1-1
- update to 2.3.1

* Wed Oct 14 2026 Remi Collet <remi@remirepo.net> - 2.3.0-1
- update to 2.3.0

* Fri Sep  4 2026 Remi Collet <remi@remirepo.net> - 2.2.2-1
- update to 2.2.2

* Sat Jul  4 2026 Remi Collet <remi@remirepo.net> - 2.2.1-1
- update to 2.2.1

* Wed Apr 29 2026 Remi Collet <remi@remirepo.net> - 2.2.0-1
- new package

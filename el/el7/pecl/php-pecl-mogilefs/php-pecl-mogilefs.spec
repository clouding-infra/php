# Adapted from remirepo spec file for php-pecl-mogilefs (0.9.3.1-11.remi)
# for mogilefs 0.9.2 on PHP 5.6 (SCL) and PHP 5.4 (non-SCL).

%if 0%{?scl:1}
%global sub_prefix %{scl_prefix}
%scl_package        php-pecl-mogilefs
%endif

# ZTS build is broken in upstream 0.9.2
%global with_zts   0
%global pecl_name  mogilefs
%global with_tests 0%{?_with_tests:1}
%if 0%{?scl:1}
%global ini_name   40-%{pecl_name}.ini
%else
%global ini_name   %{pecl_name}.ini
%global pecl_docdir %{_datadir}/doc/pecl
%endif

Summary:        PHP client library to communicate with the MogileFS storage
Name:           %{?sub_prefix}php-pecl-%{pecl_name}
Version:        0.9.2
Release:        %{rel_spec}
License:        BSD
URL:            https://pecl.php.net/package/%{pecl_name}
Source0:        https://pecl.php.net/get/%{pecl_name}-%{version}.tgz

Patch0:         mogilefs-0.9.2-memory.patch
Patch1:         mogilefs-0.9.2-put-status.patch
Patch2:         mogilefs-0.9.2-noscheme-php54.patch

BuildRequires:  libxml2-devel
BuildRequires:  neon-devel
BuildRequires:  make
BuildRequires:  %{?dtsprefix}gcc
BuildRequires:  %{?scl_prefix}php-devel < 7
BuildRequires:  %{?scl_prefix}php-pear

Requires:       %{?scl_prefix}php(zend-abi) = %{php_zend_api}
Requires:       %{?scl_prefix}php(api) = %{php_core_api}

Provides:       %{?scl_prefix}php-%{pecl_name}               = %{version}
Provides:       %{?scl_prefix}php-%{pecl_name}%{?_isa}       = %{version}
Provides:       %{?scl_prefix}php-pecl(%{pecl_name})         = %{version}
Provides:       %{?scl_prefix}php-pecl(%{pecl_name})%{?_isa} = %{version}

%if ! 0%{?scl:1}
Obsoletes:      php53-pecl-%{pecl_name}  <= %{version}
Obsoletes:      php53u-pecl-%{pecl_name} <= %{version}
Obsoletes:      php54-pecl-%{pecl_name}  <= %{version}
Obsoletes:      php54w-pecl-%{pecl_name} <= %{version}
%endif


%description
PHP MogileFS is a client library to communicate with MogileFS trackers.
Those trackers are part of the distributed filesystem MogileFS created by
Danga Interactive (http://www.danga.com/) and used in serveral large scale
projects like LiveJournal.

Package built for PHP %(%{__php} -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')%{?scl: as Software Collection (%{scl} by %{scl_vendor})}.


%prep
%setup -q -c
mv %{pecl_name}-%{version} NTS

# Don't install tests
sed -e '/role="test"/d' -i package.xml

cd NTS
%if 0%{?rhel} == 7
%patch0 -p1
%patch1 -p1
%patch2 -p1
%else
%patch -P0 -p1
%patch -P1 -p1
%patch -P2 -p1
%endif

: Fix upstream 0.9.2-dev version string in php_mogilefs.h to match published 0.9.2 package
sed -e '/#define PHP_MOGILEFS_VERSION/s/0\.9\.2-dev/0.9.2/' -i php_mogilefs.h
: Sanity check
extver=$(sed -n '/#define PHP_MOGILEFS_VERSION/{s/.* "//;s/".*$//;p}' php_mogilefs.h)
if test "x${extver}" != "x%{version}"; then
   : Error: Upstream extension version is ${extver}, expecting %{version}.
   exit 1
fi
cd ..

# Create configuration file
cat > %{ini_name} << 'EOF'
; Enable %{pecl_name} extension module
extension=%{pecl_name}.so
EOF


%build
%{?dtsenable}

cd NTS
%{_bindir}/phpize
%configure \
    --with-mogilefs \
    --with-php-config=%{_bindir}/php-config
make %{?_smp_mflags}


%install
%{?dtsenable}

make -C NTS install INSTALL_ROOT=%{buildroot}

# install config file
install -D -m 644 %{ini_name} %{buildroot}%{php_inidir}/%{ini_name}

# Install XML package description
install -D -m 644 package.xml %{buildroot}%{pecl_xmldir}/%{name}.xml

# Documentation
for i in $(grep 'role="doc"' package.xml | sed -e 's/^.*name="//;s/".*$//')
do install -Dpm 644 NTS/$i %{buildroot}%{pecl_docdir}/%{pecl_name}/$i
done


%check
cd NTS
: Minimal load test for NTS extension
%{__php} --no-php-ini \
    --define extension=%{buildroot}%{php_extdir}/%{pecl_name}.so \
    --modules | grep %{pecl_name}


%if 0%{?rhel} == 7
%posttrans
if [ -x %{__pecl} ] ; then
    %{__pecl} install --nodeps --soft --force --register-only --nobuild %{pecl_xmldir}/%{name}.xml >/dev/null || :
fi

%postun
if [ $1 -eq 0 -a -x %{__pecl} ] ; then
    %{__pecl} uninstall --nodeps --ignore-errors --register-only %{pecl_name} >/dev/null || :
fi
%endif


%files
%doc %{pecl_docdir}/%{pecl_name}

%{pecl_xmldir}/%{name}.xml
%config(noreplace) %{php_inidir}/%{ini_name}
%{php_extdir}/%{pecl_name}.so


%changelog
* Tue Dec 22 2026 clouding.io <soporte@clouding.io> - 0.9.2-2.1.cldn1.5.4
- Fix memory safety issues (F1 PHP 5 widths, F2-F7, M1-M5), HTTP status handling in put() string mode, and PHP 5.4 schemeless URL parsing.

* Thu Sep  3 2015 Remi Collet <remi@fedoraproject.org> - 0.9.2-1
- initial package, version 0.9.2 (beta)
- missing license file
  open https://github.com/lstrojny/pecl-mogilefs/issues/15
- ZTS build is broken
  open https://github.com/lstrojny/pecl-mogilefs/pull/16

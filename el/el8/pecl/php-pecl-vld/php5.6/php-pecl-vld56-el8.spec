%global _default_patch_fuzz 0
%{?scl:%scl_package php-pecl-vld}
%global pecl_name   vld
%global with_zts    0
%global ini_name    40-%{pecl_name}.ini
%global sources     %{pecl_name}-%{version}
%global _configure  ../%{sources}/configure
Summary:        Dump the internal representation of PHP scripts
Name:           %{?scl_prefix}php-pecl-%{pecl_name}
License:        PHP
Version:        0.14.0
Release:        3.1%{?dist}.cldn1
URL:            https://pecl.php.net/package/%{pecl_name}
Source0:        https://pecl.php.net/get/%{sources}.tgz
Patch0:         vld-0.14.0-rshutdown-compile-string.patch
BuildRequires:  make
BuildRequires:  gcc
BuildRequires:  %{?scl_prefix}php-devel
BuildRequires:  %{?scl_prefix}php-pear
Requires:       %{?scl_prefix}php(zend-abi) = %{php_zend_api}
Requires:       %{?scl_prefix}php(api) = %{php_core_api}
%{?_sclreq:Requires: %{?scl_prefix}runtime%{?_sclreq}%{?_isa}}
Provides:       %{?scl_prefix}php-%{pecl_name}               = %{version}
Provides:       %{?scl_prefix}php-%{pecl_name}%{?_isa}       = %{version}
Provides:       %{?scl_prefix}php-pecl(%{pecl_name})         = %{version}
Provides:       %{?scl_prefix}php-pecl(%{pecl_name})%{?_isa} = %{version}
%description
The Vulcan Logic Disassembler hooks into the Zend Engine and dumps opcodes.
%prep
%setup -q -c
sed -e "/LICENSE/s/role="doc"/role="src"/" -i package.xml
pushd %{sources}
%patch0 -p1 -b .rshutdown
popd
mkdir NTS
cat > %{ini_name} << 'EOF'
; Enable %{pecl_name} extension module
extension=%{pecl_name}.so
;vld.active=0
;vld.execute=1
;vld.save_dir="/tmp"
;vld.save_paths=0
;vld.dump_paths=1
EOF
%build
pushd %{sources}
%{__phpize}
popd
pushd NTS
%configure --enable-vld --with-php-config=%{__phpconfig}
make %{?_smp_mflags}
popd
%install
make -C NTS install INSTALL_ROOT=%{buildroot}
install -D -m 644 %{ini_name} %{buildroot}%{php_inidir}/%{ini_name}
install -D -m 644 package.xml %{buildroot}%{pecl_xmldir}/%{name}.xml
for i in CREDITS Changelog README.rst; do install -Dpm 644 %{sources}/$i %{buildroot}%{pecl_docdir}/%{pecl_name}/$i; done
%check
%{__php} --no-php-ini --define extension=%{buildroot}/%{php_extdir}/%{pecl_name}.so --modules | grep "^%{pecl_name}$"
%files
%license %{sources}/LICENSE
%doc %{pecl_docdir}/%{pecl_name}
%{pecl_xmldir}/%{name}.xml
%config(noreplace) %{php_inidir}/%{ini_name}
%{php_extdir}/%{pecl_name}.so
%changelog
* Tue Dec 29 2026 clouding.io <repos@php-repos.clouding.io> - 0.14.0-3.1.cldn1
- Restore zend_compile_string and clear path_dump_file in RSHUTDOWN to fix recursive SIGSEGV on eval() in persistent SAPIs

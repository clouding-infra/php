# Private libpq 13 for the EL6 PHP 5.6 - 7.3 PECL packages of php-repos.clouding.io (pecl pq needs libpq > 9; EL6 has
# 8.4): the same patched AlmaLinux 8 source (postgresql 13.23, libpq-13.23-2.el8_10) and configure options as the libpq
# of our EL6 PHP >= 7.4 collections (phpXY-cldn-libs), built against EL6's own OpenSSL, as the PHP 5.6 - 7.3 builds
# there. Static only (user decision 2026-10-31, b): its soname libpq.so.5 is the one of the system libpq that PHP's own
# pgsql / pdo_pgsql extensions load, so the extension links it statically with its symbols hidden (lib/static/,
# with PostgreSQL's position-independent common / port code merged in). Installed only under %{cldnprefix}.
%global cldnprefix /usr/lib64/php-cldn/libpq
%global debug_package %{nil}
%global __provides_exclude_from ^%{cldnprefix}/.*$
%global __requires_exclude ^pkgconfig\\(
%{?filter_setup:
%filter_provides_in %{cldnprefix}
%filter_from_requires /^pkgconfig(/d
%filter_setup
}

Name:           php-cldn-libpq
Version:        13.23
Release:        2.el8_10%{?dist}.cldn1
Summary:        Private static libpq 13 for the php-repos.clouding.io PHP packages (EL6 PHP 5.6 - 7.3)
License:        PostgreSQL
URL:            https://php-repos.clouding.io/
Source0:        libpq-13.23-2.el8_10-patched.tar.gz

BuildRequires:  gcc make perl openssl-devel krb5-devel

%description
libpq 13.23 (AlmaLinux 8 libpq-13.23-2.el8_10 source, all its patches), static only, under %{cldnprefix}, for
building the PECL extensions of the EL6 PHP 5.6 - 7.3 collections of php-repos.clouding.io (linked statically with its
symbols hidden). It does not replace the libpq of the system.

%package devel
Summary:        Build files for the private static libpq of the php-repos.clouding.io PHP packages (EL6)

%description devel
Headers, the static library and the pkg-config file of php-cldn-libpq (used only to build those packages).

%prep
%setup -q -c -T
tar xzf %{SOURCE0} --strip-components=1

%build
# (EL6's own GCC 4.4 / binutils 2.20, as the other EL6 private libraries: position-independent code for the static library)
export CFLAGS="%{optflags} -fPIC"
./configure --prefix=%{cldnprefix} --libdir=%{cldnprefix}/lib --includedir=%{cldnprefix}/include --with-openssl --with-gssapi \
  --without-readline --without-zlib --without-icu --without-ldap --without-perl --without-python --without-tcl
for d in src/include src/common src/port src/interfaces/libpq; do make -C $d %{?_smp_mflags}; done

%install
rm -rf %{buildroot}
for d in src/include src/interfaces/libpq; do make -C $d install DESTDIR=%{buildroot}; done
L=%{buildroot}%{cldnprefix}/lib; mkdir -p $L/static
# (static only: libpq.a with the position-independent (_shlib) common / port objects libpq is built with merged in,
# so that -lpq links it completely; the private fields of libpq.pc go into Libs, without -lpgcommon / -lpgport)
printf 'CREATE %s/static/libpq.a\nADDLIB %s/libpq.a\nADDLIB src/common/libpgcommon_shlib.a\nADDLIB src/port/libpgport_shlib.a\nSAVE\nEND\n' $L $L | ar -M
ranlib $L/static/libpq.a; ar t $L/static/libpq.a | wc -l; rm -f $L/libpq.a $L/libpq.so*
pc=$L/pkgconfig/libpq.pc; lp=$(sed -n 's/^Libs.private:[ \t]*//p' $pc | sed -E 's/-lpg(common|port)//g'); sed -i '/^Libs.private:/d; /^Requires.private:/d' $pc
sed -i "s|^Libs:.*|& $lp|" $pc; grep -E '^(Libs|Requires)' $pc
rm -rf %{buildroot}%{cldnprefix}/share %{buildroot}%{cldnprefix}/bin

%files devel
%defattr(-,root,root,-)
%dir %{cldnprefix}
%{cldnprefix}/include
%{cldnprefix}/lib

%changelog
* Mon Nov 02 2026 clouding.io <soporte@clouding.io> - 13.23-2.el8_10.cldn1
- private static libpq 13 for the EL6 PHP 5.6 - 7.3 PECL packages (pecl pq), same source as our phpXY-cldn-libs libpq

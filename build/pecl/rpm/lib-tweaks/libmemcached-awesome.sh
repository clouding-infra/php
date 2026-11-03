# libmemcached-awesome on EL6: no Sphinx there (the man pages need it): built without the man pages; libevent 2 is
# EL6's libevent2-devel package (EL6's libevent-devel is 1.4)
if [ "$EL" = 6 ]; then sed -i -E '/^BuildRequires:.*python3?-sphinx/d; s/-DBUILD_DOCS_MAN:BOOL=ON/-DBUILD_DOCS_MAN:BOOL=OFF/; /%\{_mandir\}/d; s/^(BuildRequires:.*)libevent-devel( *[<>=]+ *[0-9.]+)?/\1libevent2-devel/' $S
  # (and glibc 2.12 has clock_gettime() in librt: the library is linked with -lrt, otherwise its programs fail to link)
  sed -i '0,/^%{?dtsenable}$/s//&\nexport LDFLAGS="${LDFLAGS:-%{?__global_ldflags}} -lrt"/' $S; grep -n -- '-lrt' $S | head -1
  N2="$N2
- EL6 build-env: built without the man pages (no Sphinx on EL6); libevent 2 from EL6's libevent2-devel; linked with -lrt (glibc 2.12: clock_gettime)"; fi

# Sourced in the throwaway Fedora build container for PHP < 7.4 when the release's libxml2 is >= 2.14 (Fedora >= 45,
# libxml2 2.15): PHP < 7.4 does not build against that API, so the SCL is built against the private libxml2 2.9.7 /
# libxslt 1.1.32 of php$V-cldn-libs (cldn-libs-fc.spec, AlmaLinux 8 sources), found at run time through the RPATH.
# usage: . fc-privxml-prep.sh <spec>
S=$1; PR=/opt/remi/php$V/root/usr
# configure: libxml2 and libxslt from the SCL tree (their xml2-config / xslt-config), not from /usr
grep -q -- '--with-libxml-dir=%{_root_prefix}' $S && grep -q -- '--with-xsl=shared,%{_root_prefix}' $S
sed -i -e "s#--with-libxml-dir=%{_root_prefix}#--with-libxml-dir=$PR#g" -e "s#--with-xsl=shared,%{_root_prefix}#--with-xsl=shared,$PR#g" $S
grep -nE -- '--with-libxml-dir=|--with-xsl=' $S | sed 's/^/  fc spec: /'
# every package that links the private libraries requires php$V-cldn-libs explicitly (it does not provide the sonames)
grep -q '^%package common$' $S
sed -i -E 's/^(%package common)$/\1\nRequires: %{?scl_prefix}cldn-libs%{?_isa}/' $S
sed -i -E '0,/^BuildRequires: /s//BuildRequires: %{?scl_prefix}cldn-libs-devel\nBuildRequires: /' $S
grep -nE 'cldn-libs' $S | sed 's/^/  fc spec: /'
# the private libxml2.so.2 / libxslt.so.1 / libexslt.so.0 sonames are satisfied by php$V-cldn-libs, never by system
# packages: dropped from the automatic dependencies (Remi's own filter list, right before his %{?filter_setup}, and
# rpm's %__requires_exclude)
[ "$(grep -c '^%{?filter_setup}$' $S)" = 1 ]
python3 - $S <<'PYF'
import io, sys
p = sys.argv[1]; s = io.open(p, encoding='utf-8').read(); b = chr(92)
f = '%{?filter_from_requires: %filter_from_requires /^lib' + b + '(xml2' + b + '|xslt' + b + '|exslt' + b + ')' + b + '.so' + b + './d}\n'
s = s.replace('\n%{?filter_setup}\n', '\n' + f + '%{?filter_setup}\n', 1)
io.open(p, 'w', encoding='utf-8').write(s)
PYF
grep -n -B1 '^%{?filter_setup}$' $S | sed 's/^/  fc spec filter: /'
grep -q '__requires_exclude' $S && { echo "  fc: spec defines __requires_exclude itself"; exit 1; }
printf '%%__requires_exclude ^lib(xml2|xslt|exslt)[.]so[.]\n' > /etc/rpm/macros.zz-cldn-fc-privxml
# RPATH to the private libraries for every link (Remi's spec builds with --disable-rpath), Fedora's hardening kept
printf '%%build_ldflags %s -Wl,-rpath,%s/lib64\n' "$(rpm -E '%build_ldflags')" "$PR" >> /etc/rpm/macros.zz-cldn-fc-privxml
sed 's/^/  fc macro: /' /etc/rpm/macros.zz-cldn-fc-privxml
add_note "$CLDN_OSNAME build-env: private libxml2 2.9.7 / libxslt 1.1.32 (php$V-cldn-libs, AlmaLinux 8 sources; Fedora's libxml2 2.15 is not supported by PHP < 7.4)"

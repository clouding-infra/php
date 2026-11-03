# php-libvirt: libvirt-php.h uses ATTRIBUTE_UNUSED, which older libvirt headers defined and recent ones (Fedora 45)
# no longer do: our fix defines it, where it is not defined, with its former meaning (__attribute__((__unused__)))
sed -i '/^%build/a find . -name libvirt-php.h -exec grep -L "define ATTRIBUTE_UNUSED" {} + | xargs -r sed -i "0,/^#include/s//#ifndef ATTRIBUTE_UNUSED\\n# define ATTRIBUTE_UNUSED __attribute__((__unused__))\\n#endif\\n#include/"' $S
grep -n 'define ATTRIBUTE_UNUSED' $S | head -1
CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- our fix (where needed): libvirt-php.h defines ATTRIBUTE_UNUSED when the libvirt headers do not (recent libvirt)"

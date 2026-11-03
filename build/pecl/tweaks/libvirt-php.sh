# libvirt-php: uses libvirt's old ATTRIBUTE_UNUSED macro, which libvirt >= 8 no longer defines in its public headers:
# defined (where not defined) as __attribute__((unused)) through a forced include in this build container (passed as
# -include <header>: the definition itself has parentheses, which the build's shell command lines cannot take)
if [ "$C" = resolute ]; then printf '%s\n' '#ifndef ATTRIBUTE_UNUSED' '# define ATTRIBUTE_UNUSED __attribute__((unused))' '#endif' > /tmp/cldn-attribute-unused.h
  export DEB_CFLAGS_APPEND="${DEB_CFLAGS_APPEND:+$DEB_CFLAGS_APPEND }-include /tmp/cldn-attribute-unused.h"
  TWEAKNOTE="$TWEAKNOTE Build-env: ATTRIBUTE_UNUSED defined as __attribute__((unused)) where not defined (removed from libvirt's headers)."; fi

# php-pecl-rrd 1.1 (PHP 5.6): rrd.c calls rrdc_disconnect() (rrdtool >= 1.4) without including <rrd_client.h>, which
# declares it; GCC >= 14 rejects the implicit declaration: our fix includes it after <rrd.h> where the call is
sed -i '/^%build/a find . -name rrd.c -exec grep -L "rrd_client.h" {} + | xargs -r grep -l "rrdc_disconnect" | xargs -r sed -i "s/^#include <rrd.h>$/&\\n#include <rrd_client.h>/"' $S
grep -n 'rrd_client' $S | head -1
CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- our fix (where needed): rrd.c includes <rrd_client.h> for rrdc_disconnect() (implicit declaration, an error for GCC >= 14)"

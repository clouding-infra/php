# php-pecl-memcached 2.2 (PHP 5.6): php_memcached_server.c calls inet_ntoa() without including <arpa/inet.h>; GCC >= 14
# rejects the implicit declaration (and on 64-bit it would cut the returned pointer to an int): our fix adds the include
sed -i '/^%build/a find . -name php_memcached_server.c -exec grep -L "arpa/inet.h" {} + | xargs -r grep -l inet_ntoa | xargs -r sed -i "0,/^#include/s//#include <arpa\\/inet.h>\\n#include/"' $S
grep -n 'arpa' $S | head -1
CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- our fix (where needed): php_memcached_server.c includes <arpa/inet.h> for inet_ntoa() (implicit declaration, an error for GCC >= 14)"

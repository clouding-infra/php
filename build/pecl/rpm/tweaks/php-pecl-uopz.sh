# php-pecl-uopz 5.0 (PHP 7.0): src/function.c declares "static inline uopz_try_addref(zval *z)" without a return type,
# which GCC >= 14 rejects (implicit int); the function returns nothing: our fix declares it void (no other change)
sed -i '/^%build/a find . -name function.c -path "*src*" -exec sed -i "s/^static inline uopz_try_addref(/static inline void uopz_try_addref(/" {} +' $S
grep -n 'uopz_try_addref' $S | head -1
CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- our fix (where present): uopz_try_addref() declared void (src/function.c had no return type, an error for GCC >= 14)"

# php-pecl-inotify, EL6: glibc 2.12's <sys/inotify.h> has no IN_EXCL_UNLINK (Linux 2.6.36); our fix defines it, where
# not defined, with the kernel's value (0x04000000), so that the extension builds and registers the constant (EL6's
# kernel refuses the flag if it is used)
if [ "$EL" = 6 ]; then
  sed -i '/^%build/a find . -name inotify.c -exec grep -L "define IN_EXCL_UNLINK" {} + | xargs -r sed -i "0,/^PHP_MINIT_FUNCTION/s//#ifndef IN_EXCL_UNLINK\\n#define IN_EXCL_UNLINK 0x04000000\\n#endif\\n&/"' $S
  grep -n 'IN_EXCL_UNLINK' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env (our fix): IN_EXCL_UNLINK defined (0x04000000) where glibc 2.12 does not define it"; fi

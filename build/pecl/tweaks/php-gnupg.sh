# php-gnupg: config.m4 searches gpgme only in /usr/local, /usr and /opt
cldn_privlib_dir gpgme --with-gnupg
# (the private gpgme's gpgme.h includes gpg-error.h, from the private libgpg-error)
if cldn_has_privlib gpg-error; then export DEB_CPPFLAGS_APPEND="${DEB_CPPFLAGS_APPEND:+$DEB_CPPFLAGS_APPEND }-I/usr/lib/php-cldn/gpg-error/include"; fi

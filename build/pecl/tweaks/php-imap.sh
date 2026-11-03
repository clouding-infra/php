# php-imap on Debian 7 wheezy: configure asks pkg-config for krb5-gssapi / krb5, but wheezy's MIT Kerberos 1.10 ships no
# .pc files: equivalent ones are generated from its krb5-config in this build container only
if [ "$C" = wheezy ]; then
  mkdir -p /tmp/cldn-pc
  for m in krb5 krb5-gssapi; do a=krb5; [ $m = krb5-gssapi ] && a="krb5 gssapi"
    printf 'Name: %s\nDescription: MIT Kerberos (from krb5-config)\nVersion: %s\nCflags: %s\nLibs: %s\n' $m "$(krb5-config --version | awk '{print $NF}')" "$(krb5-config --cflags $a)" "$(krb5-config --libs $a)" > /tmp/cldn-pc/$m.pc; done
  export PKG_CONFIG_PATH="/tmp/cldn-pc${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"; cat /tmp/cldn-pc/krb5-gssapi.pc
  TWEAKNOTE="$TWEAKNOTE Build-env: krb5.pc / krb5-gssapi.pc generated from wheezy's krb5-config (Kerberos 1.10 ships none)."
fi

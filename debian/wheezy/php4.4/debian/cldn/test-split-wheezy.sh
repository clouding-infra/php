#!/bin/bash
set -u; set -o pipefail; export DEBIAN_FRONTEND=noninteractive LANG=C
O=/work/split-test; rm -rf "$O"; mkdir -p "$O"
apt-get update >"$O/apt-update.log" 2>&1
[ -f /etc/lsb-release ] && sed -i -E "s#http://(archive|security).ubuntu.com/ubuntu#http://old-releases.ubuntu.com/ubuntu#" /etc/apt/sources.list && apt-get update >/dev/null 2>&1
apt-get -y install --no-install-recommends apache2-mpm-prefork curl libssl1.0.0 openssl >"$O/base.log" 2>&1
# Minimal: CLI and common only.
dpkg -i /work/pkg3/php4-cldn-common_*.deb /work/pkg3/php4-cldn-cli_*.deb >"$O/min-install.log" 2>&1 || true
apt-get -y -f install >"$O/min-fix.log" 2>&1
/opt/php4-cldn/bin/php4 -m >"$O/min-modules.txt" 2>"$O/min-warn.txt" || true
# Add one shared module.
dpkg -i /work/pkg3/php4-cldn-mysql_*.deb >"$O/mysql-install.log" 2>&1 || true
apt-get -y -f install >"$O/mysql-fix.log" 2>&1
/opt/php4-cldn/bin/php4 -m >"$O/mysql-modules.txt" 2>"$O/mysql-warn.txt" || true
# Full metapackage plus Apache.
dpkg -i /work/pkg3/*.deb >"$O/full-install.log" 2>&1 || true
apt-get -y -f install >"$O/full-fix.log" 2>&1
printf '%s\n' '=== package status ==='; dpkg-query -W -f='${Package} ${Status} ${Version}\n' 'php4-cldn*' 'libapache2-mod-php4-cldn' 2>/dev/null | sort
printf '%s\n' '=== minimal modules ==='; cat "$O/min-modules.txt"
printf '%s\n' '=== mysql modules ==='; cat "$O/mysql-modules.txt"
/opt/php4-cldn/bin/php4 -m >"$O/full-modules.txt" 2>"$O/full-warn.txt" || true
printf '%s\n' '=== full modules ==='; cat "$O/full-modules.txt"
printf '%s\n' '=== warnings ==='; cat "$O/min-warn.txt" "$O/mysql-warn.txt"
cat >"$O/memory.php" <<'PHP'
<?php echo "before\n"; $x=str_repeat("x",64*1024*1024); echo "SHOULD-NOT-PRINT\n"; ?>
PHP
/opt/php4-cldn/bin/php4 -d memory_limit=8M "$O/memory.php" >"$O/memory.out" 2>"$O/memory.err"; echo memory_exit=$?
cat >"$O/openssl.php" <<'PHP'
<?php
$dn=array("countryName"=>"US","stateOrProvinceName"=>"CA","localityName"=>"Test","organizationName"=>"Test","commonName"=>"localhost");
$key=openssl_pkey_new(array("private_key_bits"=>512,"private_key_type"=>OPENSSL_KEYTYPE_RSA)); $csr=openssl_csr_new($dn,$key); $cert=openssl_csr_sign($csr,NULL,$key,1); openssl_x509_export($cert,$pem); $pub=openssl_get_publickey($pem); $d="split-cldn3"; $ok=openssl_sign($d,$sig,$key); $v=openssl_verify($d,$sig,$pub); $e=openssl_public_encrypt($d,$c,$pub); $r=openssl_private_decrypt($c,$p,$key); echo "RSA_OK sign=".($ok?1:0)." verify=$v encrypt=".($e?1:0)." decrypt=".($r?1:0)." roundtrip=".($p===$d?"yes":"no")."\n";
?>
PHP
/opt/php4-cldn/bin/php4 "$O/openssl.php" >"$O/openssl.out" 2>"$O/openssl.err"; echo openssl_exit=$?; cat "$O/openssl.out"; cat "$O/openssl.err"
a2dismod mpm_event >/dev/null 2>&1 || true; a2enmod mpm_prefork php4-cldn >/dev/null 2>&1 || true
cat >/var/www/i.php <<'PHP'
<?php echo "OK ".phpversion()."\n"; ?>
PHP
cat >/var/www/m.php <<'PHP'
<?php echo extension_loaded("mysql")?"MYSQL_YES\n":"MYSQL_NO\n"; ?>
PHP
apachectl -t >"$O/apache-t.txt" 2>&1; echo apache_t=$?; rm -f /var/log/apache2/error.log; apachectl start >"$O/apache-start.txt" 2>&1 || true; sleep 2
curl -sS -o "$O/page" -w 'code=%{http_code}\n' http://127.0.0.1/i.php >"$O/page-curl" 2>&1; curl -sS -o "$O/mysql-page" -w 'code=%{http_code}\n' http://127.0.0.1/m.php >"$O/mysql-curl" 2>&1
curl -sS -o "$O/memory-page" -w 'code=%{http_code}\n' http://127.0.0.1/memory.php >"$O/memory-curl" 2>&1 || true
printf '%s\n' '=== apache page ==='; cat "$O/page-curl" "$O/page" "$O/mysql-curl" "$O/mysql-page"; printf '%s\n' '=== dynamic warnings ==='; grep -R -i 'unable to load dynamic library' "$O" /var/log/apache2/error.log 2>/dev/null || true
printf '%s\n' '=== removals ==='; grep -hE 'Removing |will be REMOVED|Remv ' "$O"/*.log || true
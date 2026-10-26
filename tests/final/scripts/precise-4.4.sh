#!/bin/sh
# php-repos.clouding.io - Upgrade the installed PHP 4.4 packages for Ubuntu 12.04 LTS (Precise)
set -e
export LC_ALL=C DEBIAN_FRONTEND=noninteractive
[ "$(id -u)" = 0 ] || { echo 'Run this script as root.'; exit 1; }
CODENAME=$( (. /etc/os-release 2>/dev/null; echo "${VERSION_CODENAME:-}") )
[ -n "$CODENAME" ] || CODENAME=$(lsb_release -sc 2>/dev/null || true)
[ -n "$CODENAME" ] || CODENAME=$(sed -n "s/^DISTRIB_CODENAME=//p" /etc/lsb-release 2>/dev/null || true)
[ -n "$CODENAME" ] || CODENAME=$(sed -n "s/^VERSION=\"[0-9.]* (\([a-z]*\))\"$/\1/p" /etc/os-release 2>/dev/null || true)
[ "$CODENAME" = 'precise' ] || { echo 'This system is not Ubuntu 12.04 LTS (Precise): aborting.'; exit 1; }

# 1. php-repos.clouding.io.gpg + php-repos.clouding.io.list
mkdir -p /etc/apt/trusted.gpg.d
if command -v curl >/dev/null 2>&1; then curl -fsSL https://php-repos.clouding.io/php-repos.clouding.io.gpg -o /etc/apt/trusted.gpg.d/php-repos.clouding.io.gpg.new
else wget -q -O /etc/apt/trusted.gpg.d/php-repos.clouding.io.gpg.new https://php-repos.clouding.io/php-repos.clouding.io.gpg; fi
mv /etc/apt/trusted.gpg.d/php-repos.clouding.io.gpg.new /etc/apt/trusted.gpg.d/php-repos.clouding.io.gpg && chmod 644 /etc/apt/trusted.gpg.d/php-repos.clouding.io.gpg
cat > /etc/apt/sources.list.d/php-repos.clouding.io.list <<'PHPREPOS_EOF'
# php-repos.clouding.io: PHP 4.4 - Ubuntu 12.04 LTS (Precise)
deb [arch=amd64] http://php-repos.clouding.io/ubuntu precise php4.4 deps
PHPREPOS_EOF
apt-get update

# 2. Planned upgrades (only already installed packages)
PKGS=$(dpkg-query -W -f='${Status} ${Package}\n' 'php4' 'php4-*' 'libapache2-mod-php4' 'libapache2-mod-php4-*' 2>/dev/null | awk '$3 == "installed" {print $4}' | sort -u)
[ -n "$PKGS" ] || { echo 'No installed PHP 4.4 packages were found: nothing to upgrade.'; exit 0; }
SIM=$(apt-get -s -o Dpkg::Options::=--force-confold install --only-upgrade --no-remove --no-install-recommends $PKGS 2>&1) || { echo "$SIM"; echo 'apt cannot upgrade these packages without removals or conflicts: aborting, nothing was changed.'; exit 1; }
if echo "$SIM" | grep -qE "^(Remv|Purg) "; then echo "$SIM" | grep -E "^(Remv|Purg) "; echo 'apt would remove packages: aborting, nothing was changed.'; exit 1; fi
DOWN=0
echo "$SIM" | sed -n "s/^Inst \([^ ]*\) \[\([^]]*\)\] (\([^ ]*\) .*/\1 \2 \3/p" > /tmp/php-repos-plan.$$
while read -r PKG OLD NEW; do if dpkg --compare-versions "$NEW" lt "$OLD"; then echo "DOWNGRADE $PKG $OLD -> $NEW"; DOWN=1; fi; done < /tmp/php-repos-plan.$$
[ "$DOWN" = 0 ] || { rm -f /tmp/php-repos-plan.$$; echo 'apt would downgrade packages: aborting, nothing was changed.'; exit 1; }
if [ ! -s /tmp/php-repos-plan.$$ ]; then rm -f /tmp/php-repos-plan.$$; echo 'Everything is already up to date.'; exit 0; fi
echo 'Planned upgrades:'; cat /tmp/php-repos-plan.$$; rm -f /tmp/php-repos-plan.$$

# 3. upgrade
apt-get -y -o Dpkg::Options::=--force-confold install --only-upgrade --no-remove --no-install-recommends $PKGS
if dpkg-query -W -f='${Status}\n' 'libapache2-mod-php4' 'libapache2-mod-php4-*' 2>/dev/null | grep -q " installed$" && command -v apache2ctl >/dev/null 2>&1; then
  echo 'Reloading Apache to load the new PHP module'; apache2ctl -t && (systemctl reload apache2 2>/dev/null || service apache2 reload)
fi
echo 'Done.'

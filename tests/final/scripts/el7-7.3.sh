#!/bin/sh
# php-repos.clouding.io - Upgrade the installed PHP 7.3 packages for RHEL / CentOS / Oracle / Scientific / CloudLinux 7
set -e
export LC_ALL=C
[ "$(id -u)" = 0 ] || { echo 'Run this script as root.'; exit 1; }
if [ -r /etc/os-release ]; then ID=$( (. /etc/os-release; echo "${ID:-} ${ID_LIKE:-}") ); VER=$( (. /etc/os-release; echo "${VERSION_ID:-}") )
else ID="rhel centos"; VER=$(sed -n "s/.* release \([0-9][0-9.]*\).*/\1/p" /etc/redhat-release 2>/dev/null); fi   # EL6: no os-release
case " $ID " in *" rhel "*|*" centos "*|*" fedora "*|*" almalinux "*|*" rocky "*|*" ol "*|*" amzn "*) ;; *) echo 'This system is not RHEL / CentOS / Oracle / Scientific / CloudLinux 7: aborting.'; exit 1;; esac
[ "${VER%%.*}" = '7' ] || { echo 'This system is not RHEL / CentOS / Oracle / Scientific / CloudLinux 7: aborting.'; exit 1; }

# 1. php-repos-clouding.repo
cat > /etc/yum.repos.d/php-repos-clouding.repo <<'PHPREPOS_EOF'
# php-repos.clouding.io: PHP 7.3 - RHEL / CentOS / Oracle / Scientific / CloudLinux 7 (one repository for every PHP version)
[php-repos-clouding]
name=php-repos.clouding.io - PHP for RHEL / CentOS / Oracle / Scientific / CloudLinux 7
baseurl=https://php-repos.clouding.io/el/7/$basearch/
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://php-repos.clouding.io/el/RPM-GPG-KEY-php-repos-clouding
       https://php-repos.clouding.io/el/RPM-GPG-KEY-remi
PHPREPOS_EOF
PM=yum; command -v dnf >/dev/null 2>&1 && PM=dnf   # EL8+ dnf, EL6/EL7 yum
$PM -y -q --disablerepo='*' --enablerepo=php-repos-clouding makecache

# 2. Planned upgrades (only already installed packages)
PKGS=$(rpm -qa --qf '%{NAME}\n' 'php73' 'php73-*' | sort -u)
[ -n "$PKGS" ] || { echo 'No installed PHP 7.3 packages were found: nothing to upgrade.'; exit 0; }
SIM=$($PM upgrade --assumeno $PKGS 2>&1 || true)
if echo "$SIM" | grep -qE "^(Error|Problem|Failed to resolve)"; then echo "$SIM"; echo 'dnf cannot upgrade these packages: aborting, nothing was changed.'; exit 1; fi
if echo "$SIM" | grep -qE "^(Removing|Obsoleting|Removing dependent packages|Removing unused dependencies|Removing for dependencies):"; then echo "$SIM"; echo 'dnf would remove or obsolete packages: aborting, nothing was changed.'; exit 1; fi
if echo "$SIM" | grep -q "^Transaction Summary:"; then   # dnf5 lists the old version under every upgrade: more replaced than upgraded = obsoletes
  U=$(echo "$SIM" | sed -n "s/^ *Upgrading: *\([0-9]*\) package.*/\1/p"); R=$(echo "$SIM" | sed -n "s/^ *Replacing: *\([0-9]*\) package.*/\1/p")
  [ "${R:-0}" = "${U:-0}" ] || { echo "$SIM"; echo 'dnf would remove or obsolete packages: aborting, nothing was changed.'; exit 1; }
elif echo "$SIM" | grep -qE "^ +replacing "; then echo "$SIM"; echo 'dnf would remove or obsolete packages: aborting, nothing was changed.'; exit 1; fi
if echo "$SIM" | grep -qE "^Downgrading:"; then echo "$SIM"; echo 'dnf would downgrade packages: aborting, nothing was changed.'; exit 1; fi
if echo "$SIM" | grep -qiE "^(Nothing to do|No packages marked for update)"; then echo 'Everything is already up to date.'; exit 0; fi
echo 'Planned upgrades:'; echo "$SIM" | sed -n -e "/^Upgrading:/,/^$/p" -e "/^Updating:/,/^$/p"

# 3. upgrade
$PM -y upgrade $PKGS
echo 'Reloading PHP-FPM and the web server to load the new PHP'
for s in php73-php-fpm httpd nginx; do systemctl is-active --quiet $s 2>/dev/null && systemctl reload $s || true; done
echo 'Done.'

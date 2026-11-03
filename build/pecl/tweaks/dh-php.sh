# dh-php (build tool for the PECL packages) on Debian 7 wheezy: dpkg 1.16 / GNU make 3.81 compatibility
if [ "$C" = wheezy ]; then
  # make 3.81 runs a simple $(shell ...) without a shell, so the shell builtin "command -v" is not found: use which
  sed -i -E 's/\$\(shell command -v ([A-Za-z0-9_.-]+)\)/$(shell which \1)/g' pkg-pecl.mk
  ! grep -q 'shell command -v' pkg-pecl.mk; grep -n 'shell which' pkg-pecl.mk
  # dpkg 1.16's dpkg-parsechangelog has no -S option
  sed -i "s/dpkg-parsechangelog -SSource/dpkg-parsechangelog | sed -n 's\/^Source: \/\/p'/" gen-control
  ! grep -q 'parsechangelog -S' gen-control; grep -n 'parsechangelog' gen-control
  TWEAKNOTE="$TWEAKNOTE Debian 7 wheezy: pkg-pecl.mk uses which instead of the shell builtin command -v inside \$(shell) (GNU make 3.81 runs simple shell functions without a shell); gen-control reads the source name with dpkg-parsechangelog | sed (dpkg 1.16 has no -S)."
fi

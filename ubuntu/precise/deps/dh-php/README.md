# dh-php 5.21+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `dh-php`.

## What we changed, exactly

```
dh-php (5.21+debian7.1+cldn1) wheezy; urgency=low

  * Rebuild of Sury 5.21+ubuntu22.04.1+deb.sury.org+1 for Debian 7
    wheezy (php-repos.clouding.io), for the PHP versions of this
    release. Debian 7 wheezy: pkg-pecl.mk uses which instead of the
    shell builtin command -v inside $(shell) (GNU make 3.81 runs simple
    shell functions without a shell); gen-control reads the source name
    with dpkg-parsechangelog | sed (dpkg 1.16 has no -S). Build-env:
    debhelper compat 9 (the newest debhelper of this release). Build-env
    (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
    (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
    only) because wheezy's patch 2.6.1 cannot apply git-style copy
    diffs; the patches themselves are unchanged.

 -- clouding.io build <soporte@clouding.io>  Mon, 26 Oct 2026 17:46:58 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

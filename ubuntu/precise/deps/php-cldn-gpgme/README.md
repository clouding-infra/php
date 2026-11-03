# php-cldn-gpgme 1.18.0-3+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-gpgme`, `php-cldn-gpgme-dev`.

## What we changed, exactly

```
php-cldn-gpgme (1.18.0-3+debian7.1+cldn1) wheezy; urgency=low

  * Private gpgme for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package gpgme1.0_1.18.0-3
    (unchanged), installed under /usr/lib/php-cldn/gpgme and used only
    through the RPATH of those packages; the system's own gpgme (if any)
    is not replaced. Own minimal packaging. Build-env (Debian 7 wheezy):
    Debian's patches applied with GNU patch 2.7.6 (Debian 10's
    patch_2.7.6-3+deb10u1, built in the build container only) because
    wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
    themselves are unchanged.

 -- clouding.io <soporte@clouding.io>  Mon, 02 Nov 2026 12:25:24 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

# php-cldn-zstd 1.5.4+dfsg2-5+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-zstd`, `php-cldn-zstd-dev`.

## What we changed, exactly

```
php-cldn-zstd (1.5.4+dfsg2-5+debian7.1+cldn1) wheezy; urgency=low

  * Private zstd for the PHP extension packages of php-repos.clouding.io
    on this release: the upstream source and all patches of the
    distribution source package libzstd_1.5.4+dfsg2-5 (unchanged),
    installed under /usr/lib/php-cldn/zstd and used only through the
    RPATH of those packages; the system's own zstd (if any) is not
    replaced. Own minimal packaging. Build-env (Debian 7 wheezy):
    Debian's patches applied with GNU patch 2.7.6 (Debian 10's
    patch_2.7.6-3+deb10u1, built in the build container only) because
    wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
    themselves are unchanged.

 -- clouding.io <soporte@clouding.io>  Sat, 31 Oct 2026 13:36:31 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

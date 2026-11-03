# php-cldn-graphicsmagick 1.4+really1.3.40-4+deb12u1+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-graphicsmagick`, `php-cldn-graphicsmagick-dev`.

## What we changed, exactly

```
php-cldn-graphicsmagick (1.4+really1.3.40-4+deb12u1+debian7.1+cldn1) wheezy; urgency=low

  * Private graphicsmagick for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package
    graphicsmagick_1.4+really1.3.40-4+deb12u1 (unchanged), installed
    under /usr/lib/php-cldn/graphicsmagick and used only through the
    RPATH of those packages; the system's own graphicsmagick (if any) is
    not replaced. Own minimal packaging. Build-env (Debian 7 wheezy):
    Debian's patches applied with GNU patch 2.7.6 (Debian 10's
    patch_2.7.6-3+deb10u1, built in the build container only) because
    wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
    themselves are unchanged. Debian 7 wheezy / Ubuntu 12.04 precise:
    built without the WebP format (libwebp 0.1.3 is too old); all other
    formats unchanged.

 -- clouding.io <soporte@clouding.io>  Thu, 29 Oct 2026 07:07:41 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

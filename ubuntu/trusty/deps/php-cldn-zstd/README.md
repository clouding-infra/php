# php-cldn-zstd 1.5.4+dfsg2-5+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-zstd`, `php-cldn-zstd-dev`.

## What we changed, exactly

```
php-cldn-zstd (1.5.4+dfsg2-5+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private zstd for the PHP extension packages of php-repos.clouding.io
    on this release: the upstream source and all patches of the
    distribution source package libzstd_1.5.4+dfsg2-5 (unchanged),
    installed under /usr/lib/php-cldn/zstd and used only through the
    RPATH of those packages; the system's own zstd (if any) is not
    replaced. Own minimal packaging.

 -- clouding.io <soporte@clouding.io>  Sat, 31 Oct 2026 14:32:05 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

# php-cldn-lz4 1.9.4-1+ubuntu16.04.1+cldn1 for Ubuntu 16.04 LTS (Xenial)

Rebuilt by us, published in the `deps` component of xenial. Binary packages: `php-cldn-lz4`, `php-cldn-lz4-dev`.

## What we changed, exactly

```
php-cldn-lz4 (1.9.4-1+ubuntu16.04.1+cldn1) xenial; urgency=medium

  * Private lz4 for the PHP extension packages of php-repos.clouding.io
    on this release: the upstream source and all patches of the
    distribution source package lz4_1.9.4-1 (unchanged), installed under
    /usr/lib/php-cldn/lz4 and used only through the RPATH of those
    packages; the system's own lz4 (if any) is not replaced. Own minimal
    packaging.

 -- clouding.io <soporte@clouding.io>  Sat, 31 Oct 2026 14:00:21 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

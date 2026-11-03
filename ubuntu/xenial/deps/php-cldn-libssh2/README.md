# php-cldn-libssh2 1.10.0-3+ubuntu16.04.1+cldn1 for Ubuntu 16.04 LTS (Xenial)

Rebuilt by us, published in the `deps` component of xenial. Binary packages: `php-cldn-libssh2`, `php-cldn-libssh2-dev`.

## What we changed, exactly

```
php-cldn-libssh2 (1.10.0-3+ubuntu16.04.1+cldn1) xenial; urgency=medium

  * Private libssh2 for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package libssh2_1.10.0-3
    (unchanged), installed under /usr/lib/php-cldn/libssh2 and used only
    through the RPATH of those packages; the system's own libssh2 (if
    any) is not replaced. Own minimal packaging.

 -- clouding.io <soporte@clouding.io>  Sun, 01 Nov 2026 13:48:37 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

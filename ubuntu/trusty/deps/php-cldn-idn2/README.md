# php-cldn-idn2 2.3.3-1+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-idn2`, `php-cldn-idn2-dev`.

## What we changed, exactly

```
php-cldn-idn2 (2.3.3-1+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private idn2 for the PHP extension packages of php-repos.clouding.io
    on this release: the upstream source and all patches of the
    distribution source package libidn2_2.3.3-1 (unchanged), installed
    under /usr/lib/php-cldn/idn2 and used only through the RPATH of
    those packages; the system's own idn2 (if any) is not replaced. Own
    minimal packaging.

 -- clouding.io <soporte@clouding.io>  Sat, 31 Oct 2026 14:34:52 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

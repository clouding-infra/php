# php-cldn-libvirt 6.0.0-7+ubuntu16.04.1+cldn2 for Ubuntu 16.04 LTS (Xenial)

Rebuilt by us, published in the `deps` component of xenial. Binary packages: `php-cldn-libvirt`, `php-cldn-libvirt-dev`.

## What we changed, exactly

```
php-cldn-libvirt (6.0.0-7+ubuntu16.04.1+cldn2) xenial; urgency=medium

  * Enable built-in libvirt test driver (--with-test) so in-process
    test:///default connections work without libvirtd.

 -- clouding.io <soporte@clouding.io>  Fri, 25 Dec 2026 10:50:08 +0000

php-cldn-libvirt (6.0.0-7+ubuntu16.04.1+cldn1) xenial; urgency=medium

  * Private libvirt for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package libvirt_6.0.0-7
    (unchanged), installed under /usr/lib/php-cldn/libvirt and used only
    through the RPATH of those packages; the system's own libvirt (if
    any) is not replaced. Own minimal packaging.

 -- clouding.io <soporte@clouding.io>  Wed, 28 Oct 2026 04:58:48 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

[Source descriptor](../../../../sources/apt/php-cldn-libvirt/php-cldn-libvirt_6.0.0-7+ubuntu16.04.1+cldn2.dsc)

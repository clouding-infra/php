# php-cldn-libvirt 6.0.0-7+ubuntu14.04.1+cldn3 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-libvirt`, `php-cldn-libvirt-dev`.

## What we changed, exactly

```
php-cldn-libvirt (6.0.0-7+ubuntu14.04.1+cldn3) trusty; urgency=medium

  * Link private PIC GLib 2.50.3 archives into libvirt and hide their
    symbols to avoid collisions with system GLib in PHP processes.

 -- clouding.io <soporte@clouding.io>  Sat, 26 Dec 2026 15:22:43 +0000

php-cldn-libvirt (6.0.0-7+ubuntu14.04.1+cldn2) trusty; urgency=medium

  * Enable built-in libvirt test driver (--with-test) so in-process
    test:///default connections work without libvirtd.

 -- clouding.io <soporte@clouding.io>  Fri, 25 Dec 2026 10:56:43 +0000

php-cldn-libvirt (6.0.0-7+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private libvirt for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package libvirt_6.0.0-7
    (unchanged), installed under /usr/lib/php-cldn/libvirt and used only
    through the RPATH of those packages; the system's own libvirt (if
    any) is not replaced. Own minimal packaging. Built against the
    private php-cldn-glib (GLib 2.50; this release's GLib is too old for
    libvirt 6.0).

 -- clouding.io <soporte@clouding.io>  Wed, 28 Oct 2026 10:19:45 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

[Source descriptor](../../../../sources/apt/php-cldn-libvirt/php-cldn-libvirt_6.0.0-7+ubuntu14.04.1+cldn3.dsc)

# php-cldn-libvirt 6.0.0-7.1+debian8.1+cldn2 for Debian 8 (Jessie)

Rebuilt by us, published in the `deps` component of jessie. Binary packages: `php-cldn-libvirt`, `php-cldn-libvirt-dev`.

## What we changed, exactly

```
php-cldn-libvirt (6.0.0-7.1+debian8.1+cldn2) jessie; urgency=medium

  * Embed static PIC GLib 2.50.3 and hide its symbols to allow Enchant and
    libvirt to coexist in a Jessie Apache process.

 -- clouding.io <soporte@clouding.io>  Sun, 27 Dec 2026 12:44:48 +0000

php-cldn-libvirt (6.0.0-7.1+debian8.1+cldn1) jessie; urgency=medium

  * Native Debian 8 (jessie) build linking against libgnutls-deb0-28 and
    enabling built-in libvirt test driver (--with-test) so in-process
    test:///default connections work without libvirtd.

 -- clouding.io <soporte@clouding.io>  Fri, 25 Dec 2026 11:39:22 +0000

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

[Source descriptor](../../../../sources/apt/php-cldn-libvirt/php-cldn-libvirt_6.0.0-7.1+debian8.1+cldn2.dsc)

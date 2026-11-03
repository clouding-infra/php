# php-cldn-glib 2.50.3-2+deb9u3+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-glib`, `php-cldn-glib-dev`.

## What we changed, exactly

```
php-cldn-glib (2.50.3-2+deb9u3+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private glib for the PHP extension packages of php-repos.clouding.io
    on this release: the upstream source and all patches of the
    distribution source package glib2.0_2.50.3-2+deb9u3 (unchanged),
    installed under /usr/lib/php-cldn/glib and used only through the
    RPATH of those packages; the system's own glib (if any) is not
    replaced. Own minimal packaging.

 -- clouding.io <soporte@clouding.io>  Wed, 28 Oct 2026 10:14:35 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

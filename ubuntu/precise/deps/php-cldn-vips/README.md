# php-cldn-vips 8.10.5-2+deb11u1+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-vips`, `php-cldn-vips-dev`.

## What we changed, exactly

```
php-cldn-vips (8.10.5-2+deb11u1+debian7.1+cldn1) wheezy; urgency=low

  * Private vips for the PHP extension packages of php-repos.clouding.io
    on this release: the upstream source and all patches of the
    distribution source package vips_8.10.5-2+deb11u1 (unchanged),
    installed under /usr/lib/php-cldn/vips and used only through the
    RPATH of those packages; the system's own vips (if any) is not
    replaced. Own minimal packaging. Build-env (Debian 7 wheezy):
    Debian's patches applied with GNU patch 2.7.6 (Debian 10's
    patch_2.7.6-3+deb10u1, built in the build container only) because
    wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
    themselves are unchanged. Debian 7 wheezy: built against the private
    php-cldn-glib (GLib 2.50; wheezy's 2.33 is too old).

 -- clouding.io <soporte@clouding.io>  Wed, 28 Oct 2026 10:00:31 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

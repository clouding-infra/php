# php-cldn-glib 2.50.3-2+deb9u3+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-glib`, `php-cldn-glib-dev`.

## What we changed, exactly

```
php-cldn-glib (2.50.3-2+deb9u3+debian7.1+cldn1) wheezy; urgency=low

  * Private glib for the PHP extension packages of php-repos.clouding.io
    on this release: the upstream source and all patches of the
    distribution source package glib2.0_2.50.3-2+deb9u3 (unchanged),
    installed under /usr/lib/php-cldn/glib and used only through the
    RPATH of those packages; the system's own glib (if any) is not
    replaced. Own minimal packaging. Build-env (Debian 7 wheezy):
    Debian's patches applied with GNU patch 2.7.6 (Debian 10's
    patch_2.7.6-3+deb10u1, built in the build container only) because
    wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
    themselves are unchanged.

 -- clouding.io <soporte@clouding.io>  Wed, 28 Oct 2026 09:37:12 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

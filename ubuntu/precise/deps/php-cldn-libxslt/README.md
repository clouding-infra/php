# php-cldn-libxslt 1.1.34-4ubuntu0.20.04.3+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-libxslt`, `php-cldn-libxslt-dev`.

## What we changed, exactly

```
php-cldn-libxslt (1.1.34-4ubuntu0.20.04.3+debian7.1+cldn1) wheezy; urgency=medium

  * Private libxslt for the PHP 8.4/8.5 packages of php-repos.clouding.io on Debian 7
    wheezy (also used for Ubuntu 12.04 precise): PHP >= 8.4's ext/xsl needs libxslt
    >= 1.1.28, wheezy has 1.1.26. Ubuntu focal's libxslt 1.1.34-4ubuntu0.20.04.3
    (upstream tarball and all 8 Ubuntu patches, unchanged; PKG_CHECK_MODULES_STATIC
    defined for wheezy's pkg-config 0.26), libraries only, built
    against the private libxml2 (php-cldn-libxml2), installed under
    /usr/lib/php-cldn/libxslt and used only through the RPATH of those PHP packages;
    the system libxslt is not replaced.
  * Own minimal packaging (libraries only, no tools or documentation), as the other
    php-cldn-* packages.

 -- clouding.io <soporte@clouding.io>  Mon, 26 Oct 2026 05:00:00 +0100
```

Our complete `debian/` directory is in [`debian/`](debian/).

# php-cldn-icu 57.1-6+deb9u5+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-icu`, `php-cldn-icu-dev`.

## What we changed, exactly

```
php-cldn-icu (57.1-6+deb9u5+debian7.1+cldn1) wheezy; urgency=medium

  * Private ICU for the PHP >= 7.4 packages of php-repos.clouding.io on Debian 7
    wheezy (also used for Ubuntu 12.04 precise): PHP >= 7.4 needs ICU >= 50.1
    (8.5: >= 57.1), wheezy has 4.8. Debian 9 stretch's icu 57.1-6+deb9u5 (upstream
    tarball and all 18 Debian patches, unchanged), libraries only, installed under
    /usr/lib/php-cldn/icu and used only through the RPATH of those PHP packages; the
    system libicu48 is not replaced. ICU 57 because ICU >= 59 needs a C++11
    compiler newer than wheezy's GCC 4.7.
  * Own minimal packaging (libraries only, no tools or documentation), as the
    trusty php-cldn-icu.

 -- clouding.io <soporte@clouding.io>  Sun, 25 Oct 2026 22:30:00 +0100
```

Our complete `debian/` directory is in [`debian/`](debian/).

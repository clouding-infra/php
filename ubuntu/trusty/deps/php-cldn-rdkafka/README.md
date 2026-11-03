# php-cldn-rdkafka 2.0.2-1+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-rdkafka`, `php-cldn-rdkafka-dev`.

## What we changed, exactly

```
php-cldn-rdkafka (2.0.2-1+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private rdkafka for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package librdkafka_2.0.2-1
    (unchanged), installed under /usr/lib/php-cldn/rdkafka and used only
    through the RPATH of those packages; the system's own rdkafka (if
    any) is not replaced. Own minimal packaging.

 -- clouding.io <soporte@clouding.io>  Sat, 31 Oct 2026 18:19:52 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

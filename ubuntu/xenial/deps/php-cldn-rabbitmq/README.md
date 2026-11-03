# php-cldn-rabbitmq 0.11.0-1+deb12u3+ubuntu16.04.1+cldn2 for Ubuntu 16.04 LTS (Xenial)

Rebuilt by us, published in the `deps` component of xenial. Binary packages: `php-cldn-rabbitmq`, `php-cldn-rabbitmq-dev`.

## What we changed, exactly

```
php-cldn-rabbitmq (0.11.0-1+deb12u3+ubuntu16.04.1+cldn2) xenial; urgency=medium

  * Private rabbitmq for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package librabbitmq_0.11.0-
    1+deb12u3 (unchanged), installed under /usr/lib/php-cldn/rabbitmq
    and used only through the RPATH of those packages; the system's own
    rabbitmq (if any) is not replaced. Own minimal packaging. Rebuild
    cldn2: in the git headers of Debian's CVE patches, the author line
    set to the patch origin (rabbitmq-c upstream) and the attribution
    trailers removed; every diff, and so the built library, unchanged.

 -- clouding.io <soporte@clouding.io>  Tue, 03 Nov 2026 13:48:24 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

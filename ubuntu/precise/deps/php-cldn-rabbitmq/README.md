# php-cldn-rabbitmq 0.11.0-1+deb12u3+debian7.1+cldn2 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-rabbitmq`, `php-cldn-rabbitmq-dev`.

## What we changed, exactly

```
php-cldn-rabbitmq (0.11.0-1+deb12u3+debian7.1+cldn2) wheezy; urgency=low

  * Private rabbitmq for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package librabbitmq_0.11.0-
    1+deb12u3 (unchanged), installed under /usr/lib/php-cldn/rabbitmq
    and used only through the RPATH of those packages; the system's own
    rabbitmq (if any) is not replaced. Own minimal packaging. Build-env
    (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
    (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
    only) because wheezy's patch 2.6.1 cannot apply git-style copy
    diffs; the patches themselves are unchanged. Debian 7 wheezy:
    configured with our build-only CMake 3.25 (wheezy's CMake 2.8.9 is
    too old). Rebuild cldn2: in the git headers of Debian's CVE patches,
    the author line set to the patch origin (rabbitmq-c upstream) and
    the attribution trailers removed; every diff, and so the built
    library, unchanged.

 -- clouding.io <soporte@clouding.io>  Tue, 03 Nov 2026 13:48:52 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

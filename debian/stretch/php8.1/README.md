# PHP 8.1 for Debian 9 (Stretch)

Published version: `8.1.34-14+ubuntu16.04.1+cldn4`

```
deb http://php-repos.clouding.io/debian stretch php8.1 deps
```

The **same source and binary packages** as [Ubuntu 16.04 LTS (Xenial) PHP 8.1](../../../ubuntu/xenial/php8.1/), copied unchanged into this suite, and tested in fresh `debian/eol:stretch` containers too.

Difference: stretch has **its own curl build** in its `deps` component (see [`../deps/curl/`](../deps/curl/)). Xenial's libcurl3 needs xenial's `libssl1.0.0` and `libpsl0`, which stretch does not have.

The source, every change, the shared libraries and how to rebuild are documented there.

This suite's authenticated [source descriptor](../../../sources/apt/php8.1/php8.1_8.1.34-14+ubuntu16.04.1+cldn4.dsc) matches Xenial's. The [Debian packaging](debian/) and the [comparison against the Sury source](CHANGES-vs-sury.diff) are also available here.

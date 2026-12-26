# PHP 5.6 for Debian 9 (Stretch)

Published version: `5.6.40-109+ubuntu16.04.1+cldn3`

```
deb http://php-repos.clouding.io/debian stretch php5.6 deps
```

The **same source and binary packages** as [Ubuntu 16.04 LTS (Xenial) PHP 5.6](../../../ubuntu/xenial/php5.6/), copied unchanged into this suite, and tested in fresh `debian/eol:stretch` containers too.

Difference: stretch has **its own curl build** in its `deps` component (see [`../deps/curl/`](../deps/curl/)). Xenial's libcurl3 needs xenial's `libssl1.0.0` and `libpsl0`, which stretch does not have.

The source, every change, the shared libraries and how to rebuild are documented there.

This suite's authenticated [source descriptor](../../../sources/apt/php5.6/php5.6_5.6.40-109+ubuntu16.04.1+cldn3.dsc) matches Xenial's. The [Debian packaging](debian/) and the [comparison against the Sury source](CHANGES-vs-sury.diff) are also available here.

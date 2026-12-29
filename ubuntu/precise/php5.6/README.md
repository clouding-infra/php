# PHP 5.6 for Ubuntu 12.04 LTS (Precise)

Published version: `5.6.40-109+debian7.1+cldn3`

```
deb [arch=amd64] http://php-repos.clouding.io/ubuntu precise php5.6 deps
```

The **same source and binary packages** as [Debian 7 (Wheezy) PHP 5.6](../../../debian/wheezy/php5.6/), copied unchanged into this suite, and tested in fresh `ubuntu:12.04` containers too.

The wheezy build already uses precise's minimum library versions (see the changelog there). The website script for precise checks installed packages with `dpkg-query ${Status}`: precise's dpkg 1.16.1 has no `${db:Status-Abbrev}`.

The source, every change, the shared libraries and how to rebuild are documented there.

Precise’s authenticated [source descriptor](../../../sources/apt/php5.6/php5.6_5.6.40-109+debian7.1+cldn3.dsc) is available with the [Debian packaging](debian/) and the [comparison against the Sury source](CHANGES-vs-sury.diff).

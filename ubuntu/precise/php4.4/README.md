# PHP 4.4 for Ubuntu 12.04 LTS (Precise)

Published version: `4.4.9-1+debian7.1+cldn4`

```
deb [arch=amd64] http://php-repos.clouding.io/ubuntu precise php4.4 deps
```

The **same source and binary packages** as [Debian 7 (Wheezy) PHP 4.4](../../../debian/wheezy/php4.4/), copied unchanged into this suite, and tested in fresh `ubuntu:12.04` containers too.

The wheezy build already uses precise's minimum library versions (see the changelog there). The website script for precise checks installed packages with `dpkg-query ${Status}`: precise's dpkg 1.16.1 has no `${db:Status-Abbrev}`.

The source, every change, the shared libraries and how to rebuild are documented there.

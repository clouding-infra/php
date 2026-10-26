# PHP 7.4 for Debian 11 (Bullseye)

Published version: `1:7.4.33-31+0~20261021.121+debian11~1.gbpe9c428`

```
deb https://php-repos.clouding.io/debian bullseye php7.4 deps
```

**Not rebuilt.** Ondřej Surý's own packages (deb.sury.org) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same files with the same checksums, only the repository metadata is signed by us.

## Shared libraries

All from the release: Sury builds against the distribution's own libraries.

## How it was tested

Like every release: in a fresh `debian:bullseye` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

# PHP 5.6 for Debian 12 (Bookworm)

Published version: `5.6.40-105+0~20261022.135+debian12~1.gbp37a17e`

```
deb https://php-repos.clouding.io/debian bookworm php5.6 deps
```

**Not rebuilt.** Ondřej Surý's own packages (deb.sury.org) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same files with the same checksums, only the repository metadata is signed by us.

## Shared libraries

All from the release: Sury builds against the distribution's own libraries.

## How it was tested

Like every release: in a fresh `debian:bookworm` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

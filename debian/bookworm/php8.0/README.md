# PHP 8.0 for Debian 12 (Bookworm)

Published version: `1:8.0.30-25+0~20261021.88+debian12~1.gbpabebea`

```
deb https://php-repos.clouding.io/debian bookworm php8.0 deps
```

**Not rebuilt.** Ondřej Surý's own packages (deb.sury.org) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same files with the same checksums, only the repository metadata is signed by us.

## Shared libraries

All from the release: Sury builds against the distribution's own libraries.

## How it was tested

Like every release: in a fresh `debian:bookworm` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

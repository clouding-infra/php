# PHP 8.0 for Ubuntu 22.04 LTS (Jammy)

Published version: `1:8.0.30-25+ubuntu22.04.1+deb.sury.org+1`

```
deb https://php-repos.clouding.io/ubuntu jammy php8.0 deps
```

**Not rebuilt.** Ondřej Surý's own packages (deb.sury.org) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same files with the same checksums, only the repository metadata is signed by us.

## Shared libraries

All from the release: Sury builds against the distribution's own libraries.

## How it was tested

Like every release: in a fresh `ubuntu:22.04` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

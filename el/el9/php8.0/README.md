# PHP 8.0 for RHEL 9 / AlmaLinux 9 / Rocky 9

Published version: `php80-php 8.0.30-24.el9.remi` (software collection `php80`, installed under `/opt/remi/php80`).

**Not rebuilt.** Remi Collet's own packages (rpms.remirepo.net) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same signed RPMs, only the repository metadata is ours.

## Shared libraries

As built by Remi: the release's own libraries, plus the libraries Remi ships for it (also mirrored in this repository).

## How it was tested

Like every release: in a fresh `almalinux:9` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

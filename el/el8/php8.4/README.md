# PHP 8.4 for RHEL 8 / AlmaLinux 8 / Rocky 8

Published version: `php84-php 8.4.27-1.el8.remi` (software collection `php84`, installed under `/opt/remi/php84`).

**Not rebuilt.** Remi Collet's own packages (rpms.remirepo.net) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same signed RPMs, only the repository metadata is ours.

## Shared libraries

As built by Remi: the release's own libraries, plus the libraries Remi ships for it (also mirrored in this repository).

## How it was tested

Like every release: in a fresh `almalinux:8` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

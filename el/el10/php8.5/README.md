# PHP 8.5 for RHEL 10 / AlmaLinux 10 / Rocky 10

Published version: `php85-php 8.5.13-1.el10.remi` (software collection `php85`, installed under `/opt/remi/php85`).

**Not rebuilt.** Remi Collet's own packages (rpms.remirepo.net) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same signed RPMs, only the repository metadata is ours.

## Shared libraries

As built by Remi: the release's own libraries, plus the libraries Remi ships for it (also mirrored in this repository).

## How it was tested

Like every release: in a fresh `almalinux:10` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

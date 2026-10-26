# PHP 5.6 for CentOS / RHEL 7

Published version: `php56-php 1.2.0-6.el7.remi` (software collection `php56`, installed under `/opt/remi/php56`).

**Not rebuilt.** Remi Collet's own packages (rpms.remirepo.net) for this release already contain the php2shell fixes, so php-repos.clouding.io publishes them unchanged: the same signed RPMs, only the repository metadata is ours.

## Shared libraries

As built by Remi: the release's own libraries, plus the libraries Remi ships for it (also mirrored in this repository).

## How it was tested

Like every release: in a fresh `centos:7` container, the website upgrade script, then [`tests/modtest.php`](../../../tests/modtest.php) under CLI, CGI, FastCGI, PHP-FPM and mod_php.

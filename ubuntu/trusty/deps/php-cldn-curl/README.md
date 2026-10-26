# php-cldn-curl 7.68.0-1ubuntu2.25+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-curl`, `php-cldn-curl-dev`.

## What we changed, exactly

```
php-cldn-curl (7.68.0-1ubuntu2.25+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private libcurl for the PHP 8.4/8.5 packages of php-repos.clouding.io on Ubuntu
    14.04 (PHP >= 8.4 needs libcurl >= 7.61; trusty has 7.35): Ubuntu focal's curl
    7.68.0-1ubuntu2.25 (upstream tarball and its 53 Ubuntu fixes, unchanged; the two
    GnuTLS/NSS flavour patches are not used) built against OpenSSL 1.1 and
    installed under /usr/lib/php-cldn/curl, used only through the RPATH of those PHP
    packages; the system libcurl3 is not replaced.
  * Own minimal packaging (library only, no curl tool, no documentation packages).

 -- clouding.io <soporte@clouding.io>  Sun, 25 Oct 2026 10:00:00 +0200
```

Our complete `debian/` directory is in [`debian/`](debian/).

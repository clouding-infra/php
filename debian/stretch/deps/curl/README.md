# curl 7.68.0-1ubuntu2.25+debian9.1+cldn2 for Debian 9 (Stretch)

Rebuilt by us, published in the `deps` component of stretch. Binary packages: `curl`, `libcurl3`, `libcurl3-gnutls`, `libcurl3-nss`, `libcurl4-openssl-dev`, `libcurl4-gnutls-dev`, `libcurl4-nss-dev`, `libcurl4-doc`.

## What we changed, exactly

```
curl (7.68.0-1ubuntu2.25+debian9.1+cldn2) stretch; urgency=medium

  * Rebuild of Ubuntu focal curl 7.68.0-1ubuntu2.25 for Debian 9 stretch
    (php-repos.clouding.io): newer libcurl for PHP 8.4/8.5. Drop-in
    libcurl3 (CURL_OPENSSL_3, OpenSSL 1.0.2, same features as stretch's
    libcurl3, no brotli); debhelper compat 10. Rebuild 2:
    maintainer/changelog address soporte@clouding.io.

 -- clouding.io build <soporte@clouding.io>  Sun, 25 Oct 2026 04:18:43 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

# remi-libzip-1.11.4-1.el6.cldn1 for CentOS / RHEL 6

Rebuilt by us for this release. Spec file and patches in this directory; our source RPM is in [`https://php-repos.clouding.io/el/6/SRPMS/`](https://php-repos.clouding.io/el/6/SRPMS/).

## What we changed, exactly

```
* Sat Oct 24 2026 clouding.io build <soporte@clouding.io> - 1.11.4-1.cldn1
- EL6 private build of Fedora's libzip 1.11.4 (libzip-1.11.4-3.fc44 tarball, Fedora's feature options) in Remi's
  remi-libzip layout; tools, regression tests and docs not built
- EL6 build-env: compiled with devtoolset-9 GCC 9 (EL6 GCC 4.4 lacks deprecated("msg") attributes)
- EL6 build-env: no LZMA/XZ zip entries (EL6 liblzma 4.999.9 < 5.2 required); deflate, bzip2, zstd and AES (OpenSSL) supported
```

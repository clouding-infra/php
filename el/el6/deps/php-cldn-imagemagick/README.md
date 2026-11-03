# php-cldn-imagemagick-6.9.11.60-1.deb12u14.el6.cldn1 for CentOS / RHEL 6

Rebuilt by us for this release. Spec file and patches in this directory; our source RPM is in [`https://php-repos.clouding.io/el/6/SRPMS/`](https://php-repos.clouding.io/el/6/SRPMS/).

## What we changed, exactly

```
* Mon Oct 26 2026 clouding.io build <soporte@clouding.io> - 6.9.11.60-1.deb12u14.cldn1
- Private ImageMagick 6 for the imagick PHP packages of php-repos.clouding.io: Debian 12's
  imagemagick 8:6.9.11.60+dfsg-1.6+deb12u14 (upstream tarball and all Debian patches, unchanged)
  plus cldn-mat-utc-time.patch (GetMagickUTCTime() for Debian's coder-mat-6.9.13.59 backport) and
  cldn-mogrify-set-profile.patch (MogrifyImage passed Image** to SetImageProfile, as in upstream 6.9.13) and
  cldn-jpeg-turbo3.patch (libjpeg-turbo 3 has no lossless jpeg_decompress_struct.process field),
  installed under /usr/lib64/php-cldn/imagemagick, used only through the RPATH of those packages.
- EL6 only: TIFF coder linked against a private static libtiff 4.0.9 (AlmaLinux 8 libtiff-4.0.9-39.el8_10,
  all its patches; EL6's libtiff 3.9 lacks the libtiff 4 API); the system libtiff is not used or replaced
```

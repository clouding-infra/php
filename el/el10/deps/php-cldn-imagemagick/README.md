# php-cldn-imagemagick-6.9.11.60-1.deb12u14.el10.cldn1 for RHEL 10 / AlmaLinux 10 / Rocky 10

Rebuilt by us for this release. Spec file and patches in this directory; our source RPM is in [`https://php-repos.clouding.io/el/10/SRPMS/`](https://php-repos.clouding.io/el/10/SRPMS/).

## What we changed, exactly

```
* Mon Oct 26 2026 clouding.io build <soporte@clouding.io> - 6.9.11.60-1.deb12u14.cldn1
- Private ImageMagick 6 for the imagick PHP packages of php-repos.clouding.io: Debian 12's
  imagemagick 8:6.9.11.60+dfsg-1.6+deb12u14 (upstream tarball and all Debian patches, unchanged)
  plus cldn-mat-utc-time.patch (GetMagickUTCTime() for Debian's coder-mat-6.9.13.59 backport) and
  cldn-mogrify-set-profile.patch (MogrifyImage passed Image** to SetImageProfile, as in upstream 6.9.13) and
  cldn-jpeg-turbo3.patch (libjpeg-turbo 3 has no lossless jpeg_decompress_struct.process field),
  installed under /usr/lib64/php-cldn/imagemagick, used only through the RPATH of those packages.
```

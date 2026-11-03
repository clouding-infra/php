# php-cldn-imagemagick 6.9.11.60+dfsg-1.6+deb12u14+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-imagemagick`, `php-cldn-imagemagick-dev`.

## What we changed, exactly

```
php-cldn-imagemagick (6.9.11.60+dfsg-1.6+deb12u14+debian7.1+cldn1) wheezy; urgency=low

  * Private imagemagick for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package
    imagemagick_6.9.11.60+dfsg-1.6+deb12u14 (unchanged), installed under
    /usr/lib/php-cldn/imagemagick and used only through the RPATH of
    those packages; the system's own imagemagick (if any) is not
    replaced. Own minimal packaging. Build-env (Debian 7 wheezy):
    Debian's patches applied with GNU patch 2.7.6 (Debian 10's
    patch_2.7.6-3+deb10u1, built in the build container only) because
    wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
    themselves are unchanged. Debian 7 wheezy / Ubuntu 12.04 precise:
    built without the TIFF format (wheezy's libtiff 3.9 lacks the
    libtiff 4 API that this ImageMagick needs); no JBIG (Ubuntu 12.04
    precise has no libjbig0); all other formats are unchanged. Linked
    with -lrt (glibc 2.13 has clock_gettime() in librt).

 -- clouding.io <soporte@clouding.io>  Mon, 26 Oct 2026 22:17:30 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

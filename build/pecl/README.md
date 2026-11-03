# Building the PECL extensions

Every PECL extension that Ondřej Surý ships for Debian/Ubuntu (`php-<ext>` source packages), and every one Remi Collet ships for EL/Fedora (`php-pecl-<ext>` source RPMs), is rebuilt for each release × PHP version that php-repos.clouding.io builds itself. The extension list per release is in `ubuntu|debian|el|fedora/<release>/pecl/README.md`.

The same rules as for PHP apply:
- every build runs in a **fresh container of the target release**, with the release's own compiler and libraries;
- the release's own libraries are never replaced: a library the release lacks, or has in a version that is too old, becomes a **private copy** `php-cldn-<lib>`;
  - most of them are static libraries linked into the extension (with `-Wl,--exclude-libs,ALL`, so their symbols are not exported);
  - the shared ones live under `/usr/lib/php-cldn/<lib>` and are found only through the extension's RPATH;
- every change is written into the package changelog with its reason;
- an extension that cannot work on a release is left out there, not forced (the per-release README lists what is published).

## Debian / Ubuntu

| file | what it is |
|---|---|
| `sury-pecl-map.json`, `fetch-sury-sources.py`, `map-versions.py` | which Sury PECL source package (and which version) is built for which PHP version; downloads them, checked against their `.dsc` (the sources are in [`sources/pecl/sury/`](../../sources/pecl/sury/)) |
| `build-pecl.sh` | inside the release's container: rebuilds one Sury PECL source package for the PHP versions of that release. Version `+ubuntu<release>.1+cldnN` (wheezy: `+debian7.1+cldnN`); build-environment changes from `tweaks/<source>.sh` |
| `tweaks/` | the per-source build-environment changes and our patches (old compilers, missing headers, private libraries), each one documented in the changelog it writes |
| `build-privlib.sh`, `privlib.sh`, `privlibs/<lib>/` | the private libraries `php-cldn-<lib>`, built from Debian 12 source packages ([`sources/pecl/debian12/`](../../sources/pecl/debian12/)) with our packaging in `privlibs/<lib>/debian/` and our patches in `privlibs/<lib>/patches-cldn/` |
| `wheezy-prep.sh`, `wheezy-patch.sh` | Debian 7 wheezy build environment (debhelper compat 9, no systemd, a newer `patch` for git-style diffs) |
| `chain-imagick.sh` | one release: private ImageMagick → `dh-php` (build tool) → `php-imagick` → test |
| `queue-pecl-deb.sh`, `queue-heavy.sh` | every PECL source of one release, one after another (resumable); gRPC separately, it needs hours and ~15 GB each |
| `test-pecl-deb.sh`, `test-imagick-deb.sh` | fresh container: every extension package installed alone with `phpX.Y-cli` and loaded |
| `publish/` | staging and import into the repository (`stage-pecl.sh`, `import-pecl-apt.sh`, `import-pecl-apt-sources.sh`, `import-pecl-rpm.sh`) |

Copies work as for PHP: jessie, stretch and buster get the trusty, xenial and bionic packages, and precise gets wheezy's, except the extensions whose test fails there.

## EL / Fedora (`rpm/`)

| file | what it is |
|---|---|
| `remi-specs.sh`, `remi-pick.py`, `remi-old-srpms.sh` | which Remi source RPM (and version) is built for which PHP collection: the version Remi builds for that collection ([`sources/rpm/remi-pecl/`](../../sources/rpm/remi-pecl/)) |
| `build-pecl-rpm.sh` | inside `almalinux:<el>` / `centos:<el>` / `fedora:<n>`: rebuilds one Remi PECL source RPM for one of our collections `phpXY`; `Release: <n>` → `<n>.1%{?dist}.cldnN`, one `%changelog` entry listing every change |
| `tweaks/` | the per-extension spec / build-environment changes |
| `php-cldn-<lib>.spec`, `gen-privlib-rpm.sh`, `build-privlib-rpm.sh`, `privlib-*.py`, `privlibs-hook.inc` | the private libraries `php-cldn-<lib>` (from the same Debian 12 sources as on Debian/Ubuntu; libpq from AlmaLinux 8's) |
| `build-lib-srpm.sh`, `lib-tweaks/`, `el67-libs.inc` | Remi's library source RPMs rebuilt where Remi has none (EL6/EL7), on EL6 per collection (`phpXY-remi-<lib>` under `/opt/remi/<lib>-phpXY`, linked to that collection's OpenSSL 1.1) |
| `el6-forge*`, `build-el6-cmake.sh` | EL6 build-only tools (never published) |
| `chain-imagick-rpm.sh`, `queue-pecl-rpm.sh` | one release: imagick, then every other extension, one collection after another |
| `test-pecl-rpm.sh`, `test-pecl-rpm-only.sh`, `test-imagick-rpm.sh` | fresh container: every extension package installed alone with `phpXY-php-cli` and loaded |

## Tests

Besides the per-package tests above, all the extensions of a PHP version were installed together and run under CLI, CGI, FastCGI, PHP-FPM and mod_php ([`tests/sapitest-deb.sh`](../../tests/sapitest-deb.sh), [`tests/sapitest-rpm.sh`](../../tests/sapitest-rpm.sh)), and again from the published repository after publishing.

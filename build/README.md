# Building the packages

Every build runs in a **fresh container of the target release** (`ubuntu:14.04`, `debian/eol:wheezy`, `centos:6`, `almalinux:9`, `fedora:45`, ...). It uses the release's own compiler and libraries, so the packages only need what that release ships, plus our documented `deps` / private libraries.

All scripts work on a directory mounted at `/work` in the container. `fetch-inputs.sh` prepares that directory as `work/` at the root of this repository.

## Debian / Ubuntu (`build/debian/`)

| file | what it is |
|---|---|
| `build-distro.sh` | builds one or more source packages (`php-defaults`, `php5.6` ... `php8.5`) for trusty, xenial, bionic, focal, resolute |
| `build-wheezy.sh` | the same for Debian 7 wheezy (also published for Ubuntu 12.04 precise); helpers in `wheezy/` |
| `patches/` | our own quilt patches added to Sury's series (GCC 4.8 compatibility) |
| `privlibs/` | builds the private `php-cldn-*` libraries (trusty, wheezy) from Ubuntu focal / Debian stretch sources |
| `deps/` | builds the newer libraries of the `deps` component (curl, pcre3, wheezy's libssl1.1, libzip, ...) |
| `fetch-inputs.sh` | prepares `work/` for one release and package |

What `build-distro.sh` does, in order (every step is commented in the script):

1. Installs the build tools. Only debhelper and its helpers may come from the release's official `-backports` pocket; anything used from there is recorded in `backports-used.txt`.
2. Creates a local APT repository from `work/deps/<release>/`: our rebuilt libraries and `php-common`.
3. Unpacks Sury's source package from `work/src/<package>/`.
4. Rewrites the version from `+ubuntu22.04.1+deb.sury.org+1` to `+ubuntu<release>.1+cldnN` (wheezy: `+debian7.1+cldnN`).
5. Applies only the build-environment changes this release needs. Each one is written into the changelog entry. These are:
   - **libpq:** the `libpq-dev` version constraint is relaxed to the release's libpq.
   - **systemd:** removed on trusty and wheezy, which have none.
   - **debhelper:** compat 9 on trusty.
   - **Firebird:** no `pdo_firebird` when the release's Firebird is < 3.0.
   - **libxml2, curl, libpq and ICU (trusty and wheezy, PHP ≥ 8.4):** private copies.
   - **GCC 4.8:** patches, plus opcache without the JIT.
   - **pkg-config files:** generated where the release ships none (SASL, Oniguruma, unixODBC).
   - **zlib 1.2.11 and SQLite 3.31.1:** private, symbol-isolated static copies when the release's own are too old for PHP ≥ 8.4.
6. Installs the build dependencies (`mk-build-deps`) and builds with `dpkg-buildpackage`.
7. Writes the results to `work/out/<release>/<package>/`:
   - `packages/`: binaries, source package and `SHA256SUMS`;
   - `build.log`;
   - `build.exit`, where `0` means success.

Build `php-defaults` first: its `php-common` is used by the PHP builds.

```sh
build/debian/fetch-inputs.sh trusty php-defaults
build/debian/fetch-inputs.sh trusty php8.4
docker run --rm -v "$PWD/work:/work" ubuntu:14.04 /work/build-distro.sh 14.04 4 php-defaults php8.4
cat work/out/trusty/php8.4/build.exit
```

Set `CLDN_N` to choose the `+cldnN` suffix, for example `docker run -e CLDN_N=3 ...`.

Copies (jessie ← trusty, stretch ← xenial, buster ← bionic, precise ← wheezy) are not built again: the same files are published in both suites. Stretch's own curl is the only exception, see `debian/stretch/deps/curl/`.

## EL / Fedora (`build/rpm/`)

| file | what it is |
|---|---|
| `build-scl-el7-el10.sh` | rebuilds Remi's `phpXY-php` source RPM for EL7 – EL10 |
| `build-scl-el6.sh` | the same for EL6 (PHP 8.x) |
| `build-scl-fedora.sh` | the same for Fedora (and the latest version of the common script) |
| `build-dep.sh`, `build-pecl.sh` | rebuild Remi's library / PECL / PEAR source RPMs for releases Remi does not build them for (icu69, gd-last, oniguruma5php, libsodium-last, pcre, php-pear, jsonc, zip) |
| `cldn-libs*.spec` | the private library packages `phpXY-cldn-libs` (EL6, EL7, Fedora 45), from AlmaLinux 8 sources |
| `el6-repos.sh` | EL6 archive repositories (vault) |
| `el6-*-prep.sh`, `el7-*.sh`, `fc-privxml-prep.sh` | release-specific spec / build-environment preparation sourced by the build scripts |
| `php2shell/` | the php2shell fix for PHP 5.6 – 7.3 (Ondřej Surý's backport; Remi's 7.4 – 8.5 sources already contain it) |
| `php84/85-cldn-apache22.patch` | Apache httpd 2.2 support for EL6 (PHP ≥ 8.4 requires 2.4) |

What the build script does, in order (every step is commented in the script):

1. Sets up the release's repositories:
   - EOL releases use the archives;
   - EPEL;
   - Remi's repository;
   - our rebuilt dependencies as a local repository.
2. Unpacks Remi's source RPM from `work/srpms/`.
3. Changes the spec:
   - **Patches:** adds the php2shell patch for PHP < 7.4, and Sury's minimal OpenSSL 3 patch for PHP < 7.4 on EL ≥ 9.
   - **Release:** `Release: N` → `N.1%{?dist}.cldnN`.
   - **Changelog:** one `%changelog` entry that lists every change.
   - **Build environment:** the documented adjustments this release needs (devtoolset GCC, ICU version, OpenSSL 1.1 on EL7, private libraries, ...).
4. Builds:
   - `rpmbuild -ba` with Remi's SCL layout (`/opt/remi/phpXY`);
   - the log is checked to prove that our patches were applied;
   - patch fuzz is recorded in `fuzz.txt`.
5. Writes the RPMs and the source RPM to `work/out/<release>/php<XY>/`, with `build.log` and `build.exit`.

```sh
build/rpm/fetch-inputs.sh el9 73       # Remi's php73-php source RPM, php2shell patch, OpenSSL 3 patch, ...
docker run --rm -v "$PWD/work:/work" almalinux:9 /work/build-scl.sh 73
cat work/out/el9/php73/build.exit
```

## PHP 4.4 (`build/php4/`)

PHP 4.4.9 from Debian's php4 source package. It's built as a single tree under `/opt/php4-cldn`, split into binary packages (`php4-cldn-cli`, `-cgi`, `-common`, extensions, `libapache2-mod-php4-cldn`). Each script's header says what it does. The order is `chain.sh` (trusty) or `chain-wheezy.sh` (wheezy), which runs build, package and test.

## PECL extensions (`build/pecl/`)

The PECL extensions (Sury's `php-<ext>` source packages, Remi's `php-pecl-<ext>` source RPMs) and their private libraries `php-cldn-<lib>`: see [`pecl/README.md`](pecl/README.md).

## Fixing a new issue

1. Get the fix as a patch against the PHP version, from the PHP project, Sury or Remi.
2. **Debian / Ubuntu:**
   - add it to Sury's source package in `work/src/php<X.Y>/`: unpack it, put the patch in `debian/patches/`, append it to `debian/patches/series`, rebuild the source package;
   - or use Sury's newer upload when it already contains the fix.
   - Then run the build with the next number (`-e CLDN_N=<n+1>`).
3. **EL / Fedora:**
   - add the patch to Remi's source RPM in `work/srpms/`: a new numbered `PatchNNNN:` line plus its `%patch -P NNNN -p1` line in `%prep`, the same way `build-scl-*.sh` adds the php2shell patch;
   - or use Remi's newer source RPM when it already contains the fix.
   - Then run the build with `-e CLDN_N=<n+1>`.
4. Test with the scripts in [`tests/`](../tests/): every binary package and every SAPI, then the website upgrade script.
5. Publish, sign the repository metadata, and update the per-version README with `tools/gen-apt.py` / `tools/gen-rpm.py` (PECL: `tools/gen-pecl.py`; release pages: `tools/gen-index.py`).

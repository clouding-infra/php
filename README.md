# php-repos.clouding.io: how every package is made

[php-repos.clouding.io](https://php-repos.clouding.io) publishes PHP 4.4 and 5.6 to 8.5 for Debian, Ubuntu, RHEL/CentOS/AlmaLinux/Rocky and Fedora, with the fixes for **php2shell** (CVE-2026-109618 / CVE-2026-109619, "Avoid state corruption via bailout"). It also publishes the PECL extensions (imagick, redis, memcached, mongodb, ...) for every release × PHP version it builds itself. This repository holds everything about those packages:
- what each package is built from;
- every change we made, and why;
- which shared libraries each one uses;
- how to rebuild it;
- how it was tested.

## Published source metadata

The byte-exact originals are published on [php-repos.clouding.io](https://php-repos.clouding.io/). For the Git copies with edited changelog addresses, [`sources/EDITED-METADATA.tsv`](sources/EDITED-METADATA.tsv) records the original and Git checksums and describes the descriptor and signature metadata changes.

## The rule we follow

- **Fixed upstream packages are published unchanged.** When Ondřej Surý (deb.sury.org, Debian/Ubuntu) or Remi Collet (rpms.remirepo.net, EL/Fedora) already ship a release × PHP version with the fix, we publish their files as they are. These are marked **mirror** below.
- **Everything else is rebuilt by us.** That covers end-of-life releases and old PHP versions they no longer build. We start from their source package and change only what the release needs. Every change is written into the package changelog with its reason. These are marked **ours**.
- **The release's own libraries are never replaced.**
  - A newer library that PHP needs is either published as a separate package for that release (component `deps`), or installed as a **private copy** that only these PHP packages use, through their RPATH.
  - The private copies are `php-cldn-*` on Debian/Ubuntu and `phpXY-cldn-libs` on EL.
- **Every package is tested before it is published.** Each one is tested in fresh containers under CLI, CGI, FastCGI, PHP-FPM and mod_php, together with the upgrade script from the website. See [`tests/`](tests/).

## Layout

```
ubuntu/<release>/            debian/<release>/            el/<el6..el10>/          fedora/<fc43..fc45>/
  README.md                    README.md                    README.md                README.md
  php<X.Y>/README.md         <- one per PHP version: source, exact changes, shared libraries, rebuild, tests
  php<X.Y>/debian/           <- our complete debian/ directory (Debian/Ubuntu)
  php<X.Y>/CHANGES-vs-sury.diff   (Debian/Ubuntu)        php<X.Y>/php.spec + SOURCES/ + CHANGES-vs-remi.diff (EL/Fedora)
  deps/<package>/            <- every non-PHP package we rebuilt for that release
  pecl/README.md             <- the PECL extensions of that release: versions, PHP versions, private libraries, our changes
build/      the build scripts (Debian/Ubuntu, EL/Fedora, PHP 4.4, PECL) and how to use them -> build/README.md
sources/    every source used to build: our source packages, Sury's and Remi's sources they start from, libraries -> sources/README.md
tests/      the test scripts: modtest.php (every extension), SAPI tests, the final matrix with the website script
tools/      the generators that wrote the per-version READMEs from the published repository
```

## Releases

| Release | PHP versions | Built how |
|---|---|---|
| [Ubuntu 12.04 Precise](ubuntu/precise/) | 4.4, 5.6 – 8.5 | ours: same packages as Debian 7 wheezy |
| [Ubuntu 14.04 Trusty](ubuntu/trusty/) | 4.4, 5.6 – 8.5 | ours |
| [Ubuntu 16.04 Xenial](ubuntu/xenial/) | 5.6 – 8.5 | ours |
| [Ubuntu 18.04 Bionic](ubuntu/bionic/) | 5.6 – 8.5 | ours |
| [Ubuntu 20.04 Focal](ubuntu/focal/) | 5.6 – 8.5 | ours |
| [Ubuntu 22.04 Jammy](ubuntu/jammy/) | 5.6 – 8.5 | rebuilt from Sury sources |
| [Ubuntu 24.04 Noble](ubuntu/noble/) | 5.6 – 8.5 | rebuilt from Sury sources |
| [Ubuntu 26.04 Resolute](ubuntu/resolute/) | 5.6 – 8.5 | ours |
| [Debian 7 Wheezy](debian/wheezy/) | 4.4, 5.6 – 8.5 | ours |
| [Debian 8 Jessie](debian/jessie/) | 4.4, 5.6 – 8.5 | ours: Jessie-specific PHP 4.4, Trusty packages for PHP 5.6 – 8.5 |
| [Debian 9 Stretch](debian/stretch/) | 5.6 – 8.5 | ours: same packages as Ubuntu 16.04 xenial (own curl) |
| [Debian 10 Buster](debian/buster/) | 5.6 – 8.5 | ours: same packages as Ubuntu 18.04 bionic |
| [Debian 11 Bullseye](debian/bullseye/) | 5.6 – 8.5 | rebuilt from Sury sources |
| [Debian 12 Bookworm](debian/bookworm/) | 5.6 – 8.5 | ours (5.6 – 8.3), mirror (Sury, 8.4 – 8.5) |
| [Debian 13 Trixie](debian/trixie/) | 5.6 – 8.5 | ours (5.6 – 8.3), mirror (Sury, 8.4 – 8.5) |
| [EL6](el/el6/) | 5.6 – 8.5 | ours |
| [EL7](el/el7/) | 5.6 – 8.5 | ours |
| [EL8](el/el8/), [EL9](el/el9/), [EL10](el/el10/) | 5.6 – 8.5 | ours for 5.6 – 7.3, mirror (Remi) for 7.4 – 8.5 |
| [Fedora 43](fedora/fc43/), [44](fedora/fc44/) | 5.6 – 8.5 | ours for 5.6 – 7.3, mirror (Remi) for 7.4 – 8.5 |
| [Fedora 45](fedora/fc45/) | 5.6 – 8.5 | ours for 5.6 – 8.1, mirror (Remi) for 8.2 – 8.5 |

The built packages are attached to the [releases](https://github.com/clouding-infra/php/releases), one release per PHP version with one archive per distribution, containing that version's packages and the rebuilt or private libraries they need. The repository at php-repos.clouding.io remains the way to install and upgrade them.

## PECL extensions

For every release × PHP version we build ourselves (the **ours** rows above), the PECL extensions are rebuilt too: Ondřej Surý's PECL source packages on Debian/Ubuntu, Remi Collet's PECL source RPMs on EL/Fedora. Install them like any extension (`apt-get install php8.3-imagick`, `yum install php83-php-pecl-imagick`). Libraries a release lacks or has too old are private copies (`php-cldn-<lib>`), never a replacement of the release's own. An extension that cannot work on a release is left out there. Each release's `pecl/README.md` lists what is published; [`build/pecl/`](build/pecl/) is how they are built.

The exact version of each package is in its README. The per-version READMEs are generated from the published repository by [`tools/`](tools/), so they always match what is served.

## Fixing a new issue

See [`build/README.md`](build/README.md#fixing-a-new-issue): put the patch next to the upstream source, rebuild with the next `cldnN` number, run the tests, publish.

## Support

soporte@clouding.io

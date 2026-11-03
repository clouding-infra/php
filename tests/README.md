# Tests

Every package was tested in **fresh containers** before it was published, and the whole repository was tested again after publishing.

| file | what it does |
|---|---|
| `modtest.php` | Loads and exercises every available extension: one small real operation each, for example a hash, a regex, a JSON round trip, an image, a zip, a SQLite query, intl formatting, XML/XSL, or sodium. It prints `MODTEST_OK <sapi> <extensions> <count>`, or the failures. |
| `sapitest-deb.sh <X.Y> [local\|live]` | Debian/Ubuntu. It first installs every `phpX.Y-*` binary package of the build: `local` takes them from a build directory mounted at `/r`, `live` from php-repos.clouding.io. Then it installs Apache. Then it runs `modtest.php` under CLI, CGI, FastCGI (`php-cgi -b`), PHP-FPM and mod_php. |
| `sapitest-rpm.sh <XY>` | The same for an EL/Fedora software collection `phpXY`. |
| PECL | Every PECL extension package was first tested alone (installed with the CLI and loaded: [`build/pecl/test-pecl-deb.sh`](../build/pecl/test-pecl-deb.sh), [`build/pecl/rpm/test-pecl-rpm.sh`](../build/pecl/rpm/test-pecl-rpm.sh)), then all together with PHP under every SAPI with `sapitest-deb.sh` / `sapitest-rpm.sh` (`modtest.php` exercises imagick, redis, memcached, mongodb, ... too), then again from the published repository. |
| `final/run-final.sh [release...]` | The final matrix: every release × PHP version published on the website, `$J` containers at a time. Results go to `final/results/` and `final/summary.txt`. |
| `final/final-deb.sh`, `final/final-rpm.sh` | One release × PHP version, in a fresh container, using the **exact upgrade script the website gives**. |

`final/final-deb.sh` and `final/final-rpm.sh` check that:
- the first run with nothing installed says there is nothing to upgrade, or the distribution's own PHP is upgraded;
- after installing, a second run says "already up to date";
- the installed version is the one from php-repos.clouding.io;
- the script for another release refuses to run;
- the SAPI test passes.

The website scripts come from the page's own generator, so the tested script is byte-for-byte the one users copy. The final run after publishing: **280 release × PHP combinations, all passing**.

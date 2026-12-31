#!/usr/bin/env python3
"""Write the per-release README.md files (release facts + table of PHP versions) from the generators' summaries.
usage: gen-index.py <repo-dir>   (reads <repo-dir>/.apt-summary.json and .rpm-summary.json)"""
import json, os, sys

OUT = sys.argv[1]
NOTES = {
    'precise': ('ubuntu', 'Ubuntu 12.04 LTS (Precise)', [
        'The **same packages as [Debian 7 wheezy](../../debian/wheezy/)**: built on wheezy (glibc 2.13), installable on precise (glibc 2.15). The wheezy build already declares precise\'s minimum versions of the libraries both releases share.',
        'The APT line needs `[arch=amd64]`: the repository has no i386 index for this suite.',
        'The website upgrade script checks installed packages with `dpkg-query ${Status}`, because precise\'s dpkg 1.16.1 has no `${db:Status-Abbrev}`.']),
    'trusty': ('ubuntu', 'Ubuntu 14.04 LTS (Trusty)', [
        'Built from Sury\'s Ubuntu 22.04 source packages on trusty itself: GCC 4.8, glibc 2.19, Apache httpd 2.4, no systemd (debhelper compat 9).',
        'PHP ≥ 8.4:',
        '  - private libxml2 2.9.10, libcurl 7.68 and libpq 12.22 (`php-cldn-*`, Ubuntu focal sources), plus ICU 66.1 for PHP 8.5;',
        '  - two GCC 4.8 patches;',
        '  - opcache without the JIT on PHP 8.4, whose IR JIT crashes the non-CLI SAPIs when built by GCC 4.8.',
        'Newer libraries (OpenSSL 1.1, libsodium, argon2, PCRE2, libzip, libgd, tidy, webp) are rebuilt by us in [`deps/`](deps/).',
        'PHP 4.4 is available too.']),
    'xenial': ('ubuntu', 'Ubuntu 16.04 LTS (Xenial)', [
        'Built from Sury\'s Ubuntu 22.04 source packages on xenial itself: GCC 5, glibc 2.23.',
        'PHP ≥ 8.4: private static zlib 1.2.11 and SQLite 3.31.1, and the official PostgreSQL libpq 13. See each version\'s changelog.',
        'The same packages are published for [Debian 9 stretch](../../debian/stretch/).']),
    'bionic': ('ubuntu', 'Ubuntu 18.04 LTS (Bionic)', ['Built from Sury\'s Ubuntu 22.04 source packages on bionic itself.', 'The same packages are published for [Debian 10 buster](../../debian/buster/).']),
    'focal': ('ubuntu', 'Ubuntu 20.04 LTS (Focal)', ['Built from Sury\'s Ubuntu 22.04 source packages on focal itself.']),
    'resolute': ('ubuntu', 'Ubuntu 26.04 LTS (Resolute)', ['Built from Sury\'s Ubuntu 22.04 source packages on resolute itself, with a rebuilt PCRE 8 (`pcre3`) in [`deps/`](deps/) for PHP 5.6 – 7.2.']),
    'jammy': ('ubuntu', 'Ubuntu 22.04 LTS (Jammy)', ['The table identifies each Clouding rebuild and each mirrored Sury package.']),
    'noble': ('ubuntu', 'Ubuntu 24.04 LTS (Noble)', ['The table identifies each Clouding rebuild and each mirrored Sury package.']),
    'wheezy': ('debian', 'Debian 7 (Wheezy)', [
        'Built natively on wheezy (glibc 2.13, GCC 4.7, Apache httpd 2.2), the oldest base: the same packages are published for [Ubuntu 12.04 precise](../../ubuntu/precise/). Every PHP version from 4.4 to 8.5 builds and passes all tests.',
        'What this release needed, all documented in each changelog:',
        '  - **private libraries** (`php-cldn-*`, RPATH only): ICU 57.1 (Debian stretch), libxml2 2.9.10, libcurl 7.68, libpq 12.22 and libxslt 1.1.34 (Ubuntu focal);',
        '  - **rebuilt deps**: OpenSSL 1.1.1w, libsodium 1.0.17, libzip 1.1.2, LMDB 0.9.18, libffi 3.2.1, argon2;',
        '  - **PHP\'s own copies**: GD, zip and PCRE, because wheezy\'s are too old;',
        '  - **mod_php for Apache httpd 2.2**: the same patch as on EL6, because PHP ≥ 8.4 requires 2.4;',
        '  - **opcache**: built without the JIT on PHP ≥ 8.4;',
        '  - **compiler**: `hardening=+all,-pie` on PHP ≥ 7.4;',
        '  - **telemetry**: built without Sury\'s DNS telemetry (no `telemetry.sury.org` queries).',
        'The APT line needs `[arch=amd64]`.']),
    'jessie': ('debian', 'Debian 8 (Jessie)', ['PHP 4.4 has a Jessie-specific release. The other PHP lines use the packages from [Ubuntu 14.04 trusty](../../ubuntu/trusty/).']),
    'stretch': ('debian', 'Debian 9 (Stretch)', ['The **same PHP packages as [Ubuntu 16.04 xenial](../../ubuntu/xenial/)**, tested on stretch.', 'Exception: stretch has its own curl build in [`deps/curl/`](deps/curl/). Xenial\'s libcurl3 needs xenial-only `libssl1.0.0` / `libpsl0`.']),
    'buster': ('debian', 'Debian 10 (Buster)', ['The **same packages as [Ubuntu 18.04 bionic](../../ubuntu/bionic/)**, tested on buster.']),
    'bullseye': ('debian', 'Debian 11 (Bullseye)', ['The table identifies each Clouding rebuild and each mirrored Sury package.']),
    'bookworm': ('debian', 'Debian 12 (Bookworm)', ['The table identifies each Clouding rebuild and each mirrored Sury package.']),
    'trixie': ('debian', 'Debian 13 (Trixie)', ['The table identifies each Clouding rebuild and each mirrored Sury package.']),
    'el6': ('el', 'CentOS / RHEL 6', [
        'Every PHP version is rebuilt by us from Remi\'s source RPMs, because Remi no longer builds for EL6. They are built with devtoolset-9 GCC against EL6\'s archived repositories.',
        'Remi\'s icu69, gd-last, oniguruma5php, libsodium-last and libzip, and EPEL 7\'s argon2, are rebuilt for EL6 in [`deps/`](deps/).',
        'PHP ≥ 7.4 uses private copies (`phpXY-cldn-libs`, AlmaLinux 8 sources) of OpenSSL 1.1, libxml2, libxslt, libcurl, libpq, zlib and SQLite.',
        'PHP ≥ 8.4 has Apache httpd 2.2 support restored. php-fpm runs as a SysV service.']),
    'el7': ('el', 'CentOS / RHEL 7', [
        'Every PHP version is rebuilt by us from Remi\'s source RPMs. PHP 5.6 – 7.3 gain the php2shell patch. PHP ≥ 7.4 is built with devtoolset-11 GCC and ICU 73, and PHP ≥ 8.2 also uses OpenSSL 1.1.1 from EPEL `openssl11`.',
        'PHP 8.4 and 8.5 use private libxml2 2.9.7, libxslt 1.1.32 and libcurl 7.61.1 (`phpXY-cldn-libs`), a static zlib 1.2.11, and symbol-isolated SQLite.']),
    'el8': ('el', 'RHEL 8 / AlmaLinux 8 / Rocky 8', ['PHP 5.6 – 8.3: rebuilt by us from Remi\'s source RPMs. PHP 8.4 – 8.5: **mirror** of Remi\'s packages.']),
    'el9': ('el', 'RHEL 9 / AlmaLinux 9 / Rocky 9', ['PHP 5.6 – 8.3: rebuilt by us from Remi\'s source RPMs (PHP 5.6 – 7.3 also carry Sury\'s minimal OpenSSL 3 patch, as EL9 has only OpenSSL 3). PHP 8.4 – 8.5: **mirror** of Remi\'s packages.']),
    'el10': ('el', 'RHEL 10 / AlmaLinux 10 / Rocky 10', ['PHP 5.6 – 8.3: rebuilt by us from Remi\'s source RPMs (PHP 5.6 – 7.3 as on EL9, with GCC 14 errors kept as warnings, plus Remi\'s icu69 and pcre rebuilt in [`deps/`](deps/)). PHP 8.4 – 8.5: **mirror** of Remi\'s packages.']),
    'fc43': ('fedora', 'Fedora 43', ['PHP 5.6 – 8.3: rebuilt by us from Remi\'s source RPMs (PHP 5.6 – 7.3 the same way as EL10). PHP 8.4 – 8.5: **mirror** of Remi\'s packages.']),
    'fc44': ('fedora', 'Fedora 44', ['PHP 5.6 – 8.3: rebuilt by us from Remi\'s source RPMs (PHP 5.6 – 7.3 the same way as EL10). PHP 8.4 – 8.5: **mirror** of Remi\'s packages.']),
    'fc45': ('fedora', 'Fedora 45', ['PHP 5.6 – 8.3: rebuilt by us from Remi\'s source RPMs:',
        '  - Fedora\'s OpenSSL 3 compatibility package for PHP < 8.2;',
        '  - private libxml2 2.9.7 / libxslt 1.1.32 for PHP < 7.4 (Fedora 45 ships libxml2 2.15);',
        '  - no imap extension (Fedora no longer ships c-client).',
        'PHP 8.4 – 8.5: **mirror** of Remi\'s packages.']),
}
apt = json.load(open(os.path.join(OUT, '.apt-summary.json'))); rpm = json.load(open(os.path.join(OUT, '.rpm-summary.json')))
for rel, (osd, title, notes) in NOTES.items():
    L = ['# %s' % title, ''] + [(n if n.startswith('  ') else '- ' + n) for n in notes] + ['', '| PHP | published version | built |', '|---|---|---|']
    if rel in apt:
        for v, ver in apt[rel]['versions'].items():
            row_kind = apt[rel].get('version_kinds', {}).get(v, apt[rel]['kind'])
            kind = {'built': 'ours', 'copy': 'ours (copy)', 'mirror': 'mirror (Sury)'}[row_kind]
            L.append('| [%s](php%s/) | `%s` | %s |' % (v, v, ver, kind))
    else:
        for v, s in rpm.get(rel, {}).items():
            k, ver = s.split(' ', 1); L.append('| [%s](php%s/) | `%s` | %s |' % (v, v, ver, 'ours' if k == 'ours' else 'mirror (Remi)'))
    if os.path.isdir(os.path.join(OUT, osd, rel, 'deps')): L += ['', 'Rebuilt dependencies: [`deps/`](deps/).']
    if os.path.isdir(os.path.join(OUT, osd, rel, 'pecl')): L += ['', 'PECL extensions: [`pecl/`](pecl/).']
    open(os.path.join(OUT, osd, rel, 'README.md'), 'w', encoding='utf-8').write('\n'.join(L) + '\n')
    print(rel, len(L))

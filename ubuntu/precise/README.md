# Ubuntu 12.04 LTS (Precise)

- The **same packages as [Debian 7 wheezy](../../debian/wheezy/)**: built on wheezy (glibc 2.13), installable on precise (glibc 2.15). The wheezy build already declares precise's minimum versions of the libraries both releases share.
- The APT line needs `[arch=amd64]`: the repository has no i386 index for this suite.
- The website upgrade script checks installed packages with `dpkg-query ${Status}`, because precise's dpkg 1.16.1 has no `${db:Status-Abbrev}`.

| PHP | published version | built |
|---|---|---|
| [4.4](php4.4/) | `4.4.9-1+debian7.1+cldn5` | ours (copy) |
| [5.6](php5.6/) | `5.6.40-109+debian7.1+cldn2` | ours (copy) |
| [7.0](php7.0/) | `7.0.33-97+debian7.1+cldn2` | ours (copy) |
| [7.1](php7.1/) | `7.1.33-85+debian7.1+cldn2` | ours (copy) |
| [7.2](php7.2/) | `7.2.34-70+debian7.1+cldn2` | ours (copy) |
| [7.3](php7.3/) | `7.3.33-41+debian7.1+cldn2` | ours (copy) |
| [7.4](php7.4/) | `1:7.4.33-37+debian7.1+cldn2` | ours (copy) |
| [8.0](php8.0/) | `1:8.0.30-31+debian7.1+cldn2` | ours (copy) |
| [8.1](php8.1/) | `8.1.34-14+debian7.1+cldn2` | ours (copy) |
| [8.2](php8.2/) | `8.2.37-1+debian7.1+cldn1` | ours (copy) |
| [8.3](php8.3/) | `8.3.38-1+debian7.1+cldn1` | ours (copy) |
| [8.4](php8.4/) | `8.4.29-1+debian7.1+cldn1` | ours (copy) |
| [8.5](php8.5/) | `8.5.14-1+debian7.1+cldn1` | ours (copy) |

Rebuilt dependencies: [`deps/`](deps/).

PECL extensions: [`pecl/`](pecl/).

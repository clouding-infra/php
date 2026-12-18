# Debian 9 (Stretch)

- The **same PHP packages as [Ubuntu 16.04 xenial](../../ubuntu/xenial/)**, tested on stretch.
- Exception: stretch has its own curl build in [`deps/curl/`](deps/curl/). Xenial's libcurl3 needs xenial-only `libssl1.0.0` / `libpsl0`.

| PHP | published version | built |
|---|---|---|
| [5.6](php5.6/) | `5.6.40-109+ubuntu16.04.1+cldn1` | ours (copy) |
| [7.0](php7.0/) | `7.0.33-97+ubuntu16.04.1+cldn1` | ours (copy) |
| [7.1](php7.1/) | `7.1.33-85+ubuntu16.04.1+cldn1` | ours (copy) |
| [7.2](php7.2/) | `7.2.34-70+ubuntu16.04.1+cldn1` | ours (copy) |
| [7.3](php7.3/) | `7.3.33-41+ubuntu16.04.1+cldn1` | ours (copy) |
| [7.4](php7.4/) | `1:7.4.33-37+ubuntu16.04.1+cldn1` | ours (copy) |
| [8.0](php8.0/) | `1:8.0.30-31+ubuntu16.04.1+cldn1` | ours (copy) |
| [8.1](php8.1/) | `8.1.34-14+ubuntu16.04.1+cldn1` | ours (copy) |
| [8.2](php8.2/) | `8.2.36-2+ubuntu16.04.1+cldn1` | ours (copy) |
| [8.3](php8.3/) | `8.3.37-2+ubuntu16.04.1+cldn1` | ours (copy) |
| [8.4](php8.4/) | `8.4.28-2+ubuntu16.04.1+cldn1` | ours (copy) |
| [8.5](php8.5/) | `8.5.13-2+ubuntu16.04.1+cldn1` | ours (copy) |

Rebuilt dependencies: [`deps/`](deps/).

PECL extensions: [`pecl/`](pecl/).

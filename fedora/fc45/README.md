# Fedora 45

- PHP 5.6 – 8.3: rebuilt by us from Remi's source RPMs:
  - Fedora's OpenSSL 3 compatibility package for PHP < 8.2;
  - private libxml2 2.9.7 / libxslt 1.1.32 for PHP < 7.4 (Fedora 45 ships libxml2 2.15);
  - no imap extension (Fedora no longer ships c-client).
- PHP 8.4 – 8.5: **mirror** of Remi's packages.

| PHP | published version | built |
|---|---|---|
| [5.6](php5.6/) | `5.6.40-47.1.fc45.cldn4` | ours |
| [7.0](php7.0/) | `7.0.33-47.1.fc45.cldn4` | ours |
| [7.1](php7.1/) | `7.1.33-34.1.fc45.cldn4` | ours |
| [7.2](php7.2/) | `7.2.34-32.1.fc45.cldn4` | ours |
| [7.3](php7.3/) | `7.3.33-25.1.fc45.cldn3` | ours |
| [7.4](php7.4/) | `7.4.33-32.1.fc45.cldn3` | ours |
| [8.0](php8.0/) | `8.0.30-22.1.fc45.cldn3` | ours |
| [8.1](php8.1/) | `8.1.34-7.1.fc45.cldn3` | ours |
| [8.2](php8.2/) | `8.2.37-1.1.fc45.cldn1` | ours |
| [8.3](php8.3/) | `8.3.38-1.1.fc45.cldn1` | ours |
| [8.4](php8.4/) | `8.4.29-1.fc45.remi` | mirror (Remi) |
| [8.5](php8.5/) | `8.5.14-1.fc45.remi` | mirror (Remi) |

Rebuilt dependencies: [`deps/`](deps/).

PECL extensions: [`pecl/`](pecl/).

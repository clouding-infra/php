# pcre3 2:8.39-15build1+ubuntu26.04.1+cldn3 for Ubuntu 26.04 LTS (Resolute)

Rebuilt by us, published in the `deps` component of resolute. Binary packages: `libpcre3`, `libpcre3-udeb`, `libpcrecpp0v5`, `libpcre3-dev`, `libpcre3-dbg`, `pcregrep`, `libpcre16-3`, `libpcre32-3`.

## What we changed, exactly

```
pcre3 (2:8.39-15build1+ubuntu26.04.1+cldn3) resolute; urgency=medium

  * Rebuild of Ubuntu noble pcre3 2:8.39-15build1 for Ubuntu 26.04 (php-
    repos.clouding.io): PCRE 8.x, needed by PHP 5.6-7.2. Only change:
    libpcre.so.3 stays in /usr/lib/<triplet> (merged /usr) instead of
    being moved to /lib. Rebuild 3: maintainer/changelog address
    soporte@clouding.io.

 -- clouding.io build <soporte@clouding.io>  Sun, 25 Oct 2026 04:30:17 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).

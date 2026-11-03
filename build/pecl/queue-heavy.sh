#!/bin/bash
# The heavy PECL sources (gRPC: ~15 GB of build tree and hours each), one release after another, never two at once.
# usage: queue-heavy.sh <release>=<image> ...
cd /root/php-repos-build/pecl
for a in "$@"; do QUEUE_HEAVY=1 ./queue-pecl-deb.sh ${a%%=*} ${a#*=}; done

#!/bin/bash
# stage 2 (rerun with real builds): two releases at a time
cd /root/php-repos-build/pecl
./queue-pecl-deb.sh trusty ubuntu:14.04 & ./queue-pecl-deb.sh xenial ubuntu:16.04 & wait
./queue-pecl-deb.sh bionic ubuntu:18.04 & ./queue-pecl-deb.sh focal ubuntu:20.04 & wait
./queue-pecl-deb.sh resolute ubuntu:26.04 & ./queue-pecl-deb.sh wheezy debian/eol:wheezy & wait
echo ALL_DONE > out/queue-pecl-all.done

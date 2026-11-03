#!/bin/bash
cd /root/php-repos-build/pecl
./chain-imagick.sh xenial ubuntu:16.04 & ./chain-imagick.sh bionic ubuntu:18.04 & ./chain-imagick.sh focal ubuntu:20.04 & ./chain-imagick.sh wheezy debian/eol:wheezy ubuntu:12.04 &
wait; ./chain-imagick.sh resolute ubuntu:26.04; echo QUEUE_DONE > out/queue-imagick.done

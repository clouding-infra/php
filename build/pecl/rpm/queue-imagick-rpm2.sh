#!/bin/bash
cd /root/php-repos-build/pecl/rpm
./chain-imagick-rpm.sh el7 centos:7 84 85 & ./chain-imagick-rpm.sh el9 almalinux:9 56 70 71 72 73 & ./chain-imagick-rpm.sh el10 almalinux:10 56 70 71 72 73 &
wait; ./chain-imagick-rpm.sh fc43 fedora:43 56 70 71 72 73 & ./chain-imagick-rpm.sh fc44 fedora:44 56 70 71 72 73 & ./chain-imagick-rpm.sh fc45 fedora:45 56 70 71 72 73 74 80 81 &
wait; echo QUEUE_DONE > ../out/queue-imagick-rpm2.done

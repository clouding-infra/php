#!/bin/bash
# Sourced inside centos:6: point base, SCL and EPEL at the archives (CentOS 6 is EOL; kernel.org copy of the vault)
VAULT=https://archive.kernel.org/centos-vault/6.10
rm -f /etc/yum.repos.d/*.repo
cat > /etc/yum.repos.d/el6-vault.repo <<R
[base]
name=CentOS 6.10 base (vault)
baseurl=$VAULT/os/x86_64/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-6
[updates]
name=CentOS 6.10 updates (vault)
baseurl=$VAULT/updates/x86_64/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-6
[sclo-rh]
name=CentOS 6.10 SCLo rh (vault)
baseurl=$VAULT/sclo/x86_64/rh/
gpgcheck=0
[epel]
name=EPEL 6 (archive)
baseurl=https://archives.fedoraproject.org/pub/archive/epel/6/x86_64/
gpgcheck=0
R

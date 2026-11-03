#!/bin/bash
# Inside almalinux:9: rebuild the source RPMs of older Remi extension versions that Remi still builds for an old PHP
# collection but no longer publishes as source RPMs (remi-pick.py reports them as MISSING): the spec and its files
# from Remi's own git repository (git.remirepo.net, the last commit whose spec has that version) and the extension's
# original tarball (spec Source0, normally pecl.php.net), unchanged; output: /work/pecl/rpm/remi/srpms/
# usage: remi-old-srpms.sh <file with "name version" lines>    (log lines: /work/pecl/rpm/remi/old-srpms.log)
L=/work/pecl/rpm/remi/old-srpms.log
dnf -y -q install git rpm-build rpmdevtools python3 >/dev/null 2>&1
while read n v; do
  [ -n "$n" ] || continue; d=/tmp/og/$n; rm -rf $d; mkdir -p /tmp/og
  ok=""; for u in https://git.remirepo.net/rpms/php/pecl/$n.git https://git.remirepo.net/rpms/php/$n.git; do timeout 300 git clone -q $u $d 2>/dev/null && { ok=1; break; }; done
  [ -n "$ok" ] || { echo "$n $v NOREPO" >> $L; continue; }
  cd $d; s=$n.spec; [ -f $s ] || s=$(ls *.spec 2>/dev/null | head -1)
  # (newest commit first, on every branch (older series live on their own branches): the last one at that version)
  c=""; for h in $(git log --all --format=%H -- $s); do
    git show $h:$s > /tmp/og/s.spec 2>/dev/null || continue
    w=$(rpmspec -q --srpm --qf '%{version}' /tmp/og/s.spec 2>/dev/null); [ "$w" = "$v" ] && { c=$h; break; }; done
  [ -n "$c" ] || { echo "$n $v NOCOMMIT" >> $L; cd /; continue; }
  git checkout -q $c; mkdir -p /tmp/og/src; cp -a . /tmp/og/src-$n; rm -rf /tmp/og/src-$n/.git
  (cd /tmp/og/src-$n && spectool -g -S $s >/dev/null 2>&1)
  r=$(rpmbuild -bs --define "_sourcedir /tmp/og/src-$n" --define "_srcrpmdir /work/pecl/rpm/remi/srpms" --define "vendeur remi" --define "dist .remi" /tmp/og/src-$n/$s 2>&1 | sed -n 's/^Wrote: //p')
  if [ -n "$r" ]; then echo "$n $v OK $(basename $r) commit=$c" >> $L; else echo "$n $v NOSRPM commit=$c" >> $L; fi
  cd /; rm -rf $d /tmp/og/src-$n
done < $1
echo DONE >> $L

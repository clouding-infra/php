# Sourced by the build scripts on Debian 7 wheezy only (build container, never shipped): GNU patch 2.7.6 (Debian 10's
# patch_2.7.6-3+deb10u1 source) in /opt/cldn-patch, first in PATH. wheezy's patch 2.6.1 cannot apply git-style
# copy/rename diffs, which some current distribution security patches use; the patches themselves are not changed.
if [ ! -x /opt/cldn-patch/bin/patch ]; then
  ( set -e; rm -rf /tmp/gp && mkdir /tmp/gp && cd /tmp/gp; dpkg-source --no-check -x /work/pecl/src/patch_2.7.6-3+deb10u1.dsc p >/dev/null
    # (the generated autotools files are current: refresh their timestamps so make does not try to rerun automake)
    cd p; touch aclocal.m4; sleep 1; touch configure; sleep 1; find . -name Makefile.in -exec touch {} +; touch config.hin 2>/dev/null || true
    ./configure --prefix=/opt/cldn-patch >/dev/null && make -j4 >/dev/null && make install >/dev/null )
fi
export PATH=/opt/cldn-patch/bin:$PATH; patch --version | head -1
WHEEZYNOTE=" Build-env (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the build container only) because wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches themselves are unchanged."

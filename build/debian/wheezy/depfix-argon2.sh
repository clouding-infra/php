# sourced by build-wheezy-deps.sh in the argon2 source (wheezy build-env):
# - dpkg 1.16 has no DEB_TARGET_GNU_CPU; for a native build it equals DEB_HOST_GNU_CPU (x86_64)
# - wheezy's dh_auto_clean runs "make distclean", which argon2's Makefile does not have: "make clean" instead
sed -i 's/^export OPTTARGET=\$(DEB_TARGET_GNU_CPU)$/export OPTTARGET=$(DEB_HOST_GNU_CPU)/' debian/rules
grep -q '^export OPTTARGET=$(DEB_HOST_GNU_CPU)$' debian/rules
printf '\noverride_dh_auto_clean:\n\t$(MAKE) clean\n' >> debian/rules
FIXNOTE=" OPTTARGET from DEB_HOST_GNU_CPU (dpkg 1.16 has no DEB_TARGET_GNU_CPU; same value for a native build); clean with make clean."

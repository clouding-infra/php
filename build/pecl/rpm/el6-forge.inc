# (sourced on EL6 by the RPM build scripts, build container only) rpm 4.8 lacks the "forge" macros (%forgemeta,
# %forgesource, %forgesetup) that newer Remi specs use: the standard definitions of redhat-rpm-config (EL9, unchanged:
# macros.forge and its Lua modules, in Lua 5.1's default module path)
cp /work/pecl/rpm/el6-forge/macros.forge /etc/rpm/macros.zz-forge
mkdir -p /usr/share/lua/5.1; cp -r /work/pecl/rpm/el6-forge/lua/fedora /usr/share/lua/5.1/

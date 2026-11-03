# Release "<r>%{?dist}" -> "<r>.1%{?dist}.cldnN" and our %changelog entry (CLDN_NOTE: extra lines), in a spec file.
# Runs with Python 2.6 (EL6) to 3.x. usage: spec-release.py <spec>
import io, os, re, sys, time
p = sys.argv[1]
s = io.open(p, encoding='utf-8').read()
# (the release may contain macros, e.g. "0.3.%{prever}%{?dist}%{!?scl:...}": everything before %{?dist} is kept;
# every Release line, as a spec may have one per %if branch, e.g. a git snapshot and a release)
s, n = re.compile(r'^Release:\s*(\S*?)%\{\?dist\}', re.M).subn(lambda m: u'Release: %s.1%%{?dist}.cldn%s' % (m.group(1), os.environ.get('CLDN_N', '1')), s)
assert n, 'Release line'
note = u'- rebuild for this release (php-repos.clouding.io)'
if os.environ.get('CLDN_NOTE'):
    note += u'\n' + os.environ['CLDN_NOTE']
entry = u'%%changelog\n* %s clouding.io build <soporte@clouding.io>\n%s\n\n' % (time.strftime('%a %b %d %Y'), note)
s = re.compile(r'^%changelog\n', re.M).sub(lambda x: entry, s, 1)
io.open(p, 'w', encoding='utf-8').write(s)

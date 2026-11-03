# Insert, before the first Requires: line of the spec, an explicit dependency on our private library php-cldn-<lib> and
# the filter that drops the automatic requirements on its sonames (the private copy does not advertise them).
# One block for all the private libraries of the spec (called once per library: the block is merged, as rpm 4.8 takes
# a single %filter_setup). Runs with Python 2.6 (EL6) to 3.x. usage: privlib-requires.py <spec> <lib> <soname> [...]
import io, re, sys
p, lib, sonames = sys.argv[1], sys.argv[2], sys.argv[3:]
s = io.open(p, encoding='utf-8').read()
B, E = u'# cldn-privlibs:', u'# end cldn-privlibs\n'
libs, sons = [], []
m = re.search(r'^# cldn-privlibs: (.*); sonames: (.*)\n(?:.*\n)*?# end cldn-privlibs\n', s, re.M)
if m:
    libs, sons = m.group(1).split(), m.group(2).split()
    s = s[:m.start()] + s[m.end():]
for x in [lib]:
    if x not in libs: libs.append(x)
for x in sonames:
    if x not in sons: sons.append(x)
bs = u'\\'
rx = u'|'.join(n.replace(u'.', bs * 2 + u'.') for n in sons)
r48 = (bs + u'|').join(n.replace(u'.', bs + u'.') for n in sons)
add = (B + u' ' + u' '.join(libs) + u'; sonames: ' + u' '.join(sons) + u'\n'
       # (a collection's phpXY-cldn-libs is named as is; our private libraries are php-cldn-<lib>)
       + u''.join(u'Requires:      ' + (l if l.endswith(u'-cldn-libs') else u'php-cldn-' + l) + u'%{?_isa}\n' for l in libs)
       + u'%global __requires_exclude ^(' + rx + u')\n'
       + u'%{?filter_setup:\n%filter_from_requires /^' + bs + u'(' + r48 + bs + u')/d\n%filter_setup\n}\n' + E)
# (in the main package's preamble, outside any %if: after the last top-level line before the first %description)
lines = s.split(u'\n'); depth = 0; at = 0
for i, ln in enumerate(lines):
    if ln.startswith(u'%description'): break
    if re.match(r'%if(arch|narch|os|nos)?\b', ln): depth += 1
    elif ln.startswith(u'%endif'): depth -= 1
    if depth == 0: at = i + 1
lines.insert(at, add.rstrip(u'\n'))
s = u'\n'.join(lines)
io.open(p, 'w', encoding='utf-8').write(s)

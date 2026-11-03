#!/usr/bin/python3
# Which Remi source RPM to rebuild for each extension and PHP version: the version Remi itself builds for that PHP
# collection (Remi's EL8/EL9 "safe" repositories, phpXY-php-<name> packages: remi/remi-el*-built.txt; the highest one
# when the lists have several) when that source RPM is available, in Remi's latest packaging of that version (the
# highest release: later releases carry Remi's fixes for newer PHP versions); a version Remi builds but whose source
# RPM is no longer published is reported (MISSING, stderr) and not replaced by another one. Extensions Remi does not
# build for a collection are not built either.
# usage: remi-pick.py <specs.json> <XY ...>     prints "XY name srpm" lines
# specs.json: {srpm: {"name":..., "version":..., ...}} (made by remi-specs.sh)
import glob, json, os, re, sys

def vkey(s):
    # (rpm-like ordering: numeric and alphabetic segments; "~" sorts before anything, as in rpm)
    out = []
    for t in re.findall(r'~|\d+|[A-Za-z]+', s):
        out.append((-1, 0, '') if t == '~' else (1, int(t), '') if t.isdigit() else (0, 0, t))
    return out

specs = json.load(open(sys.argv[1]))
have = {}   # (name, version) -> (release key, srpm)
for s, d in specs.items():
    m = re.match(r'.*-([^-]+)-([^-]+)\.src\.rpm$', s)
    rel = m.group(2) if m else ''
    k = (d['name'], d['version'])
    if k not in have or vkey(rel) > have[k][0]:
        have[k] = (vkey(rel), s)
built = {}   # (XY, srpm name) -> version
for f in sorted(glob.glob(os.path.join(os.path.dirname(sys.argv[1]), 'remi-el*-built.txt'))):
    for l in open(f):
        p = l.split()
        if len(p) != 2: continue
        m = re.match(r'php(\d\d)-(php-.+)$', p[0])
        if not m: continue
        xy, n = m.group(1), m.group(2)
        # (binary php56-php-pecl-apcu comes from source php-pecl-apcu; Remi's own base names are kept)
        v = p[1].split('-')[0]
        built.setdefault((xy, n), set()).add(v)

def supports(srpm, xy):
    # (the PHP range of the source RPM, specs.json min / max (inclusive), against the collection's PHP X.Y)
    d = specs[srpm]; x = xy[0] + '.' + xy[1:] + '.0'
    if d.get('min') and vkey(x) < vkey(d['min'] if d['min'].count('.') > 1 else d['min'] + '.0'): return False
    if d.get('max') and vkey(x) > vkey(d['max']): return False
    return True

names = sorted(set(d['name'] for d in specs.values()))
for xy in sys.argv[2:]:
    for n in names:
        vs = built.get((xy, n))
        if not vs: continue
        # (the highest version Remi built for the collection whose source RPM supports that PHP version)
        pick = None
        for v in sorted(vs, key=vkey, reverse=True):
            s = have.get((n, v))
            if s and supports(s[1], xy): pick = s[1]; break
        if pick: print(xy, n, pick)
        else: print('MISSING %s %s-%s' % (xy, n, max(vs, key=vkey)), file=sys.stderr)

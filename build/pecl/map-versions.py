# Print the PHP versions Sury builds <source> <version> for (from sury-pecl-map.json), e.g. "5.6" or "7.4 8.0 ... 8.5".
# Python 2.7 and 3. usage: map-versions.py <map.json> <source> <version>
import json, re, sys
m = json.load(open(sys.argv[1]))
pk = m.get(sys.argv[2], {}).get(sys.argv[3], [])
vs = set()
for p in pk:
    x = re.match(r'php(\d+\.\d+)-', p)
    if x:
        vs.add(x.group(1))
print(' '.join(sorted(vs, key=lambda v: [int(i) for i in v.split('.')])))

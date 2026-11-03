# Insert, before the first Requires: line of the spec, an explicit dependency on the private ImageMagick and the filter
# that drops the automatic libMagick* soname requirements (the private copy does not advertise them).
# Runs with Python 2.6 (EL6) to 3.x. usage: php-pecl-imagick-requires.py <spec>
import io, re, sys
p = sys.argv[1]
s = io.open(p, encoding='utf-8').read()
bs = u'\\' * 2   # the spec needs a doubled backslash before each literal dot of the regex
add = (u'Requires:      php-cldn-imagemagick%{?_isa}\n'
       u'%global __requires_exclude ^libMagick(Core|Wand)-6' + bs + u'.Q16' + bs + u'.so.*$\n'
       u'%{?filter_setup:\n%filter_from_requires /^libMagick\\(Core\\|Wand\\)-6\\.Q16\\.so/d\n%filter_setup\n}\n')
s = re.compile(r'^(Requires:)', re.M).sub(lambda m: add + m.group(1), s, 1)
io.open(p, 'w', encoding='utf-8').write(s)

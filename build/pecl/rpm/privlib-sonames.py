# Fill in the soname filters of a php-cldn-<lib> spec written by gen-privlib-rpm.sh: @RX@ (rpm >= 4.9
# __requires_exclude regex, each dot as a doubled backslash and a dot, names joined with |) and @R48@ (rpm 4.8
# %filter_from_requires sed pattern, each dot as backslash-dot, names joined with backslash-bar).
# usage: privlib-sonames.py <spec> <soname> [<soname> ...]
import io, sys
p, names = sys.argv[1], sys.argv[2:]
bs = u'\\'
rx = u'|'.join(n.replace(u'.', bs * 2 + u'.') for n in names)
r48 = (bs + u'|').join(n.replace(u'.', bs + u'.') for n in names)
s = io.open(p, encoding='utf-8').read().replace(u'@RX@', rx).replace(u'@R48@', r48)
io.open(p, 'w', encoding='utf-8', newline='\n').write(s)

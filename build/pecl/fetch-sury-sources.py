#!/usr/bin/env python3
"""Download every Sury PECL source package version listed in sury-pecl-map.json (jammy uploads of ppa:ondrej/php)
into <dir>, checked against the .dsc checksums: current versions from the PPA index, older ones through Launchpad's
publishing history. usage: fetch-sury-sources.py <map.json> <dir>"""
import hashlib, json, lzma, os, re, sys, urllib.parse, urllib.request
MAP, D = sys.argv[1:]; os.makedirs(D, exist_ok=True)
import socket   # (IPv4 only: the build host has no IPv6 route)
_gai = socket.getaddrinfo
socket.getaddrinfo = lambda h, p, f=0, *a, **k: _gai(h, p, socket.AF_INET, *a, **k)
P = 'https://ppa.launchpadcontent.net/ondrej/php/ubuntu'
API = 'https://api.launchpad.net/1.0/~ondrej/+archive/ubuntu/php'
idx = {}
for st in lzma.decompress(urllib.request.urlopen(P + '/dists/jammy/main/source/Sources.xz', timeout=120).read()).decode().split('\n\n'):
    p = re.search(r'^Package: (\S+)', st, re.M)
    if p: idx[(p.group(1), re.search(r'^Version: (\S+)', st, re.M).group(1))] = st
def get(url, out):
    if not os.path.exists(out):
        with urllib.request.urlopen(url, timeout=300) as r, open(out + '.tmp', 'wb') as f: f.write(r.read())
        os.rename(out + '.tmp', out)
def verify(dsc):
    t = open(dsc, encoding='utf-8').read()
    for h, _, f in re.findall(r'^ ([0-9a-f]{64}) (\d+) (\S+)$', re.search(r'^Checksums-Sha256:\n((?: .*\n?)+)', t, re.M).group(1), re.M):
        assert hashlib.sha256(open(os.path.join(D, f), 'rb').read()).hexdigest() == h, f
ok = bad = 0
for src, vers in sorted(json.load(open(MAP)).items()):
    for ver in vers:
        nover = ver.split(':', 1)[-1]; dsc = os.path.join(D, '%s_%s.dsc' % (src, nover))
        try:
            st = idx.get((src, ver))
            if st:
                d = re.search(r'^Directory: (\S+)', st, re.M).group(1)
                for f in re.findall(r'^ [0-9a-f]{64} \d+ (\S+)$', re.search(r'^Checksums-Sha256:\n((?: .*\n?)+)', st, re.M).group(1), re.M):
                    get('%s/%s/%s' % (P, d, f), os.path.join(D, f))
            else:   # older upload: Launchpad publishing history
                q = urllib.parse.urlencode({'ws.op': 'getPublishedSources', 'source_name': src, 'version': ver, 'exact_match': 'true', 'distro_series': 'https://api.launchpad.net/1.0/ubuntu/jammy'})
                e = json.load(urllib.request.urlopen(API + '?' + q, timeout=120))['entries']
                assert e, 'not on Launchpad'
                for u in json.load(urllib.request.urlopen(e[0]['self_link'] + '?ws.op=sourceFileUrls', timeout=120)):
                    get(u, os.path.join(D, urllib.parse.unquote(u.rsplit('/', 1)[1])))
            verify(dsc); ok += 1
        except Exception as x:
            bad += 1; print('FAIL', src, ver, x, flush=True)
print('sources ok:', ok, 'failed:', bad)

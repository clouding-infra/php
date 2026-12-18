#!/usr/bin/env python3
"""Download and verify Clouding APT source files into a repository checkout."""
import argparse
import csv
import gzip
import hashlib
from pathlib import Path
import re
from urllib.error import HTTPError
from urllib.parse import quote
from urllib.request import urlopen


REPOSITORY = 'https://php-repos.clouding.io'
SUITES = {
    'ubuntu': ('precise', 'trusty', 'xenial', 'bionic', 'focal', 'jammy', 'noble', 'resolute'),
    'debian': ('wheezy', 'jessie', 'stretch', 'buster', 'bullseye', 'bookworm', 'trixie'),
}
PECL_PRODUCERS = {'precise': 'wheezy', 'jessie': 'trusty', 'stretch': 'xenial', 'buster': 'bionic'}
COMPONENTS = (
    'php4.4', 'php5.6', 'php7.0', 'php7.1', 'php7.2', 'php7.3', 'php7.4',
    'php8.0', 'php8.1', 'php8.2', 'php8.3', 'php8.4', 'php8.5', 'deps',
)


def source_path(suite, component, package, filename):
    core = package == component or package == 'php4-cldn'
    pecl_dep = package in ('dh-php', 'libvirt-php') or (
        package.startswith('php-') and not package.startswith('php-cldn-')
        and package != 'php-defaults'
    )
    if core or (component == 'deps' and not pecl_dep):
        return Path('sources', 'apt', package, filename)
    if '.orig.' in filename:
        return Path('sources', 'pecl', 'sury', filename)
    return Path('sources', 'apt-pecl', PECL_PRODUCERS.get(suite, suite), filename)


def fetch(url):
    with urlopen(url, timeout=120) as response:
        return response.read()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('out', type=Path, help='repository directory containing sources/')
    args = parser.parse_args()
    edited = {}
    manifest = args.out / 'sources' / 'EDITED-METADATA.tsv'
    if manifest.is_file():
        with manifest.open(newline='') as stream:
            edited = {Path(row['repo_path']): row for row in csv.DictReader(stream, delimiter='\t')}
    seen = {}
    total = 0

    for family, suites in SUITES.items():
        repository = f'{REPOSITORY}/{family}'
        for suite in suites:
            for component in COMPONENTS:
                index = f'{repository}/dists/{suite}/{component}/source/Sources.gz'
                try:
                    sources = gzip.decompress(fetch(index)).decode()
                except HTTPError as error:
                    if error.code == 404:
                        continue
                    raise
                for stanza in sources.split('\n\n'):
                    fields = dict(re.findall(r'^(Package|Version|Directory): +(\S+)', stanza, re.M))
                    if 'cldn' not in fields.get('Version', ''):
                        continue
                    checksums = re.search(r'^Checksums-Sha256: *\n((?: +[^\n]+\n?)+)', stanza, re.M)
                    if checksums is None:
                        raise ValueError(f'Missing Checksums-Sha256 in {index}: {fields}')
                    for line in checksums[1].splitlines():
                        digest, size, filename = line.split()
                        if Path(filename).name != filename or filename in ('.', '..'):
                            raise ValueError(f'Invalid source filename: {filename}')
                        expected = (digest, int(size))
                        relative = source_path(suite, component, fields['Package'], filename)
                        if relative in seen:
                            if seen[relative] != expected:
                                raise ValueError(f'Conflicting checksums: {relative}')
                            continue
                        destination = args.out / relative
                        if destination.exists():
                            content = destination.read_bytes()
                        elif relative in edited:
                            raise ValueError(f'Restore the edited file from Git: {relative}')
                        else:
                            url = f"{repository}/{fields['Directory']}/{quote(filename)}"
                            content = fetch(url)
                        actual = (hashlib.sha256(content).hexdigest(), len(content))
                        row = edited.get(relative)
                        if row:
                            original = (row['original_sha256'], int(row['original_size']))
                            git_copy = (row['git_sha256'], int(row['git_size']))
                            if expected != original or actual != git_copy:
                                raise ValueError(f'Edited source metadata mismatch: {relative}')
                        elif actual != expected:
                            raise ValueError(f'Size or SHA-256 mismatch: {relative}')
                        if not destination.exists():
                            destination.parent.mkdir(parents=True, exist_ok=True)
                            with destination.open('xb') as output:
                                output.write(content)
                        seen[relative] = expected
                        total += len(content)
    print(f'apt sources: {len(seen)} files, {total} bytes')


if __name__ == '__main__':
    main()

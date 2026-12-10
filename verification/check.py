"""Validate the Matrix Bougerol source snapshot without invoking Lean or Lake."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import re
import subprocess
import tomllib
from lean_lex import spans, token_hash, self_test

if not __debug__:
    raise SystemExit('Run Python without optimization so source checks execute.')
ROOT = Path(__file__).resolve().parents[1]
ALLOWED_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
NAMES = {'BougerolComparator.matrix_bougerol_identity',
         'BougerolComparator.matrix_bougerol_infinite_time_law'}
PRODUCTION = {'MatrixBougerol.Theorem13.matrix_bougerol_identity',
              'MatrixBougerol.Theorem11.matrix_bougerol_infinite_time_law'}


def load(rel):
    return json.loads((ROOT / rel).read_text(encoding='utf-8'))


def payload():
    paths = []
    for directory, dirs, files in os.walk(ROOT):
        dirs[:] = sorted(d for d in dirs if d not in {'.lake', '.git', '__pycache__'})
        for name in sorted(dirs + files):
            assert not (Path(directory) / name).is_symlink(), name
        paths.extend(Path(directory) / name for name in sorted(files))
    return paths


def validate():
    self_test()
    expected = {}
    for line in (ROOT / 'verification/files.sha256').read_text().splitlines():
        digest, rel = line.split('  ', 1)
        assert re.fullmatch('[0-9a-f]{64}', digest), rel
        path = ROOT / rel
        assert path.resolve().is_relative_to(ROOT), rel
        assert rel not in expected, rel
        assert path.is_file() and not path.is_symlink(), rel
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, rel
        expected[rel] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in payload()}
    assert actual == set(expected) | {'verification/files.sha256'}, sorted(actual ^ (set(expected) | {'verification/files.sha256'}))
    assert not (ROOT / '.github').exists(), 'Automation is outside this package.'
    assert (ROOT / 'lean-toolchain').read_text().strip() == 'leanprover/lean4:v4.35.0'
    ledger = load('verification/lean-sources.json')
    assert {p for p in actual if p.endswith('.lean')} == set(ledger)
    holes = []
    for rel, entry in ledger.items():
        text = (ROOT / rel).read_text(encoding='utf-8')
        assert token_hash(text) == entry['executable_token_sha256'], rel
        for kind, body in spans(text):
            if kind == 'identifier' and body in {'sorry', 'admit', 'axiom'}:
                holes.append((rel, body))
    assert holes == [('comparators/Challenge.lean', 'sorry')] * 2, holes
    source = load('verification/source.json')
    pairs = {k: v['executable_token_sha256'] for k,v in sorted(ledger.items()) if k != 'verification/Check.lean'}
    assert hashlib.sha256(json.dumps(pairs, separators=(',', ':')).encode()).hexdigest() == source['mathematical_source_sha256']
    lock = load('lake-manifest.json')
    pins = {p['name']: p['rev'] for p in lock['packages'] if p['type'] == 'git'}
    assert pins == {p['name']: p['rev'] for p in source['external_packages']}
    config = tomllib.loads((ROOT / 'lakefile.toml').read_text())
    assert config['defaultTargets'] == ['MatrixBougerol']
    assert config['lean_lib'] == [
        {'name':'MatrixBougerol'},
        {'name':'Challenge', 'srcDir':'comparators', 'roots':['Challenge','StatementImports']},
        {'name':'Solution', 'srcDir':'comparators'}]
    local = {p['name']:p for p in lock['packages'] if p['type'] == 'path'}
    assert set(local) == {'laguerrePilot', 'cauchyMoments'}
    for name, package in local.items():
        assert package['dir'] == 'vendor/' + name and not package['copy']
        assert (ROOT / package['dir']).is_dir()
        requirement = next(p for p in config['require'] if p['name'] == name)
        assert requirement == {'name':name, 'path':package['dir']}
        companion = load(package['dir'] + '/lake-manifest.json')
        assert all(p['type'] == 'git' for p in companion['packages'])
        assert pins == {p['name']:p['rev'] for p in companion['packages']}
        assert (ROOT / package['dir'] / 'lean-toolchain').read_text() == (ROOT / 'lean-toolchain').read_text()
        requirements = tomllib.loads((ROOT / package['dir'] / 'lakefile.toml').read_text())['require']
        assert requirements == [{'name':'mathlib','git':'https://github.com/leanprover-community/mathlib4.git','rev':pins['mathlib']}]
    for p in lock['packages']:
        if p['type'] == 'git':
            assert re.fullmatch('[0-9a-f]{40}', p['rev'])
            assert p['url'].split('/')[3] in {'leanprover', 'leanprover-community'}
    challenge = (ROOT / 'comparators/Challenge.lean').read_text()
    solution = (ROOT / 'comparators/Solution.lean').read_text()
    actual = solution.split('namespace BougerolComparator\n', 1)[1]
    actual = re.sub(r' :=\n  MatrixBougerol\.Theorem(?:11|13)\.[^\n]+', ' := by\n  sorry', actual)
    assert actual == challenge.split('namespace BougerolComparator\n', 1)[1]
    statements = load('verification/statements.json')['statements']
    assert {s['declaration'] for s in statements} == NAMES
    assert {s['production_declaration'] for s in statements} == PRODUCTION
    for statement in statements:
        name = statement['declaration'].split('.')[-1]
        start = challenge.index('theorem ' + name + '\n')
        end = challenge.index(' := by\n  sorry', start)
        assert challenge[start:end] == statement['signature']
        assert token_hash(challenge[start:end]) == statement['signature_token_sha256']
    for rel in ['comparators/comparator.json','comparators/comparator-independent.json']:
        comparator = load(rel)
        assert set(comparator['theorem_names']) == NAMES
        assert set(comparator['permitted_axioms']) == ALLOWED_AXIOMS
        assert comparator['challenge_module'] == 'Challenge' and comparator['solution_module'] == 'Solution'
        assert comparator.get('definition_names', []) == []
        for command in comparator.get('external_kernels', {}).values():
            assert all(not Path(word).is_absolute() for word in command)
    historical = load('verification/evidence/historical-source-contract.json')
    for rel, entry in historical['source_hashes'].items():
        assert entry['packaged_token_sha256'] == ledger[rel]['executable_token_sha256']
    # Relative Markdown links refer to included files. External links are not fetched.
    for path in payload():
        if path.suffix != '.md':
            continue
        for target in re.findall(r'\]\(([^\s)]+)(?:\s+"[^\"]*")?\)', path.read_text()):
            if '://' in target or target.startswith('#'):
                continue
            linked = (path.parent / target.split('#')[0]).resolve()
            assert linked.is_relative_to(ROOT) and linked.exists(), (path.relative_to(ROOT), target)
    print(f'PASS: {len(expected)} file hashes; {len(ledger)} Lean token contracts.')
    print('PASS: bundled dependency configuration, unchanged public pins, paired statements, isolated challenge holes, relative documentation links.')
    print('No Lean build, comparator run or kernel replay was invoked.')


def axiom_log(path):
    reports = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", Path(path).read_text(), re.S)
    found = set()
    for name, raw in reports:
        assert {a.strip() for a in raw.split(',') if a.strip()} <= ALLOWED_AXIOMS, name
        found.add(name)
    assert NAMES | PRODUCTION <= found, ('Missing axiom reports', (NAMES | PRODUCTION) - found)
    print('PASS: four required recursive axiom reports use only permitted axioms.')


def dependencies():
    lock = load('lake-manifest.json')
    for p in lock['packages']:
        if p['type'] != 'git':
            continue
        checkout = ROOT / lock['packagesDir'] / p['name']
        result = subprocess.check_output(['git','-C',str(checkout),'rev-parse','HEAD'], text=True).strip()
        assert result == p['rev'], p['name']
        subprocess.run(['git','-C',str(checkout),'diff','--quiet','HEAD','--'], check=True)
    print('PASS: materialized public dependency revisions and tracked source state.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--axiom-log')
    parser.add_argument('--dependencies', action='store_true')
    options = parser.parse_args()
    validate()
    if options.axiom_log:
        axiom_log(options.axiom_log)
    if options.dependencies:
        dependencies()

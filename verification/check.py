"""Validate this source snapshot without building or executing Lean."""
from pathlib import Path
import hashlib
import json
import re
import tomllib
from lean_lex import spans, token_hash, self_test

ROOT = Path(__file__).resolve().parents[1]

def load(name):
    return json.loads((ROOT / name).read_text())

def require(condition, message):
    if not condition:
        raise SystemExit(message)

def main():
    self_test()
    expected = {}
    for line in (ROOT / 'verification/files.sha256').read_text().splitlines():
        digest, name = line.split('  ', 1)
        p = ROOT / name
        require(p.resolve().is_relative_to(ROOT) and p.is_file() and not p.is_symlink(), name)
        require(hashlib.sha256(p.read_bytes()).hexdigest() == digest, 'Hash mismatch ' + name)
        expected[name] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*') if p.is_file()
              and not any(x in {'.lake','.git','__pycache__'} for x in p.relative_to(ROOT).parts)}
    require(actual == set(expected) | {'verification/files.sha256'}, 'File inventory differs')
    require(not (ROOT/'.github').exists(), 'Unexpected automation directory')
    sources = load('verification/lean-sources.json')
    holes = []
    modules = set()
    for rel, info in sources.items():
        text = (ROOT/rel).read_text()
        require(token_hash(text) == info['executable_token_sha256'], 'Token mismatch ' + rel)
        modules.add(info['module'])
        for kind, word in spans(text):
            if kind == 'identifier' and word in {'sorry','admit','axiom'}:
                holes.append((rel,word))
    require(len(holes) == 26 and all(p.endswith('/Challenge.lean') and w == 'sorry' for p,w in holes),
            'Unexpected proof placeholders or axioms: ' + repr(holes[:20]))
    rootlock = load('lake-manifest.json')
    public = {p['name']:p['rev'] for p in rootlock['packages'] if p['type']=='git'}
    allowed_owners = {'leanprover','leanprover-community'}
    for lockfile in [ROOT/'lake-manifest.json', *ROOT.glob('vendor/*/lake-manifest.json')]:
        lock = json.loads(lockfile.read_text())
        for package in lock['packages']:
            if package['type']=='git':
                require(package['url'].split('/')[3] in allowed_owners, 'Nonpublic dependency')
                require(package['rev']==public[package['name']], 'Public pin differs')
            else:
                require(package['type']=='path', 'Unsupported package')
                dest=(lockfile.parent/package['dir']).resolve()
                require(dest.is_relative_to(ROOT/'vendor') and (dest/'lakefile.toml').is_file(),
                        'Missing bundled dependency ' + str(dest))
    for configfile in [ROOT/'lakefile.toml',*ROOT.glob('vendor/*/lakefile.toml')]:
        config=tomllib.loads(configfile.read_text())
        for dep in config.get('require',[]):
            if 'path' in dep:
                require((configfile.parent/dep['path']/'lakefile.toml').is_file(),'Missing path')
            else:
                require(dep.get('rev') == public.get(dep['name']), 'Unpinned external dependency')
    ledger=load('verification/statements.json')['statements']
    names=set()
    for suite in ['arrays','analytic']:
        config=load('comparators/'+suite+'.json')
        names.update(config['theorem_names'])
        require(set(config['permitted_axioms'])=={'propext','Classical.choice','Quot.sound'},'Axiom policy')
        for key in ['challenge_module','solution_module']:
            require((ROOT/'comparators'/(config[key].replace('.','/')+'.lean')).is_file(),'Missing comparator')
    require(names=={s['declaration'] for s in ledger} and len(names)==26,'Target ledger')
    for entry in ledger:
        text=(ROOT/entry['challenge']).read_text()
        start=re.search(r'^theorem '+entry['declaration'].split('.')[-1]+r'\b',text,re.M).start()
        end=text.index(':= by',start)
        require(token_hash(text[start:end].rstrip())==entry['signature_token_sha256'],'Statement changed')
    for md in ROOT.glob('*.md'):
        for target in re.findall(r'\]\(([^)]+)\)',md.read_text()):
            if '://' not in target and not target.startswith('#'):
                require((md.parent/target.split('#')[0]).exists(),'Broken link '+md.name+' '+target)
    print(f'PASS inventory and SHA-256 hashes, {len(expected)} files')
    print(f'PASS executable-token inventory, {len(sources)} Lean sources')
    print('PASS pinned public dependencies and bundled local dependency paths')
    print('PASS 26 challenge signatures and isolated specification placeholders')
    print('PASS documentation links and absence of workflow directory')

if __name__ == '__main__':
    main()

"""Export public comparator inputs into a new directory, never the live proof workspaces."""

import hashlib
import json
import os
import re
import sqlite3
import subprocess
import sys
import tomllib
from collections import defaultdict
from contextlib import closing
from pathlib import Path


BUILD = ('lakefile.toml', 'lake-manifest.json', 'lean-toolchain')
INDEX = '''# Lean proofs

[Replay instructions and evidence limits](../proofs.md) · [Discovery register](../../DISCOVERIES.md)

Start with the frozen statement, including its definitions and hypotheses. The proof is a separate
module. Numbers link to accepted comparator runs, not to papers or independent peer review.

| Project | Frozen statement | Proof | Receipts (mode and ID) |
| --- | --- | --- | --- |
'''


def evidence(db, cwd):
    for (text,) in db.execute('''WITH local AS (SELECT id FROM swarms WHERE cwd=?)
            SELECT body FROM posts WHERE swarm IN local UNION ALL
            SELECT result FROM tasks WHERE swarm IN local AND result IS NOT NULL''', (cwd,)):
        yield text


class PrivateMaterial(ValueError):
    """The complete project must stay out of the public archive."""


def checked(path):
    if path.resolve() != path or not path.is_file():
        raise ValueError(f'Unsafe or missing input: {path}')
    data = path.read_bytes()
    if re.search(r'/home/|/Users/|/tmp/|[\x00]|BEGIN .*PRIVATE KEY|(?:ghp_|github_pat_|sk-)[\w-]{16,}|'
                 r'(?:token|password|api_key)\s*[:=]\s*\S+', data.decode(), re.I):
        raise PrivateMaterial(f'Private material in {path}')
    return data


def sources(root, lock, solution):
    # Only the generated projects' simple import form is supported. Never glob a scratch tree.
    files = {}

    def visit(name):
        if name in files:
            return
        data = checked(root / name)
        for imports in re.findall(r'^\s*(?:(?:public|meta|private)\s+)*import\s+([^\n]+)',
                                  data.decode(), re.M):
            for module in imports.partition('--')[0].split():
                if not re.fullmatch(r'[A-Za-z0-9_]+(?:\.[A-Za-z0-9_]+)*', module):
                    raise ValueError(f'Unsupported import in {root / name}: {module}')
                if module.split('.')[0] in {'Mathlib', 'Lean', 'Std', 'Init', 'Batteries', 'Aesop', 'Qq'}:
                    continue
                if module == 'Challenge':
                    visit('Challenge.lean')
                elif module == 'Statements' or module.startswith('Lemmas.'):
                    visit('src/' + module.replace('.', '/') + '.lean')
                else:
                    raise ValueError(f'Unrecognized import in {root / name}: {module}')
        files[name] = data

    for name, digest in [('Challenge.lean', lock), ('src/Main.lean', solution)]:
        visit(name)
        if hashlib.sha256(files[name]).hexdigest() != digest:
            raise ValueError(f'Receipt mismatch: {root / name}')
    visit('src/Statements.lean')
    return files


def package(root, integrity, theorem_names, runs):
    first = runs[0]
    files = sources(root, first['challenge_sha256'], first['solution_sha256'])
    if not theorem_names or not all(re.fullmatch(r"[\w.']+", name) for name in theorem_names):
        raise ValueError(f'Invalid theorem names: {root.name}')
    config = dict(challenge_module='Challenge', solution_module='Main', theorem_names=theorem_names,
                  permitted_axioms=['Classical.choice', 'Quot.sound', 'propext'], enable_nanoda=True)
    receipts = []
    for run in runs:
        log = Path(run.pop('log_path'))
        mode = run['mode']
        if mode not in ('plain', 'paranoid') or not re.fullmatch(
                rf'comparator-{mode}-\d+(?:-[0-9a-f]+)?\.log', log.name):
            raise ValueError(f'Unexpected verifier record: {root.name}')
        if log.parent == root.parent / '.verify' / root.name:
            if json.loads(checked(Path(str(log) + '.json'))) != config:
                raise ValueError(f'Verifier configuration changed: {root.name}')
            run['config'] = 'run file'
        elif log.parent == root / 'logs':
            run['config'] = 'reconstructed from ledger (legacy)'
        else:
            raise ValueError(f'Unexpected verification path: {root.name}')
        run['reported_kernels'] = json.loads(run.pop('kernels_json'))
        if not all(re.fullmatch('[a-z0-9-]+', kernel) for kernel in run['reported_kernels']):
            raise ValueError(f'Invalid kernel record: {root.name}')
        receipts.append(run)
    files['comparator.json'] = (json.dumps(config, indent=2) + '\n').encode()
    for name in BUILD:
        files[name] = checked(root / name)
    hashes = {name: hashlib.sha256(data).hexdigest() for name, data in files.items()}
    recorded = integrity / (root.name + '.json')
    if recorded.exists():
        if json.loads(checked(recorded)) != {name: hashes[name] for name in BUILD}:
            raise ValueError(f'Build integrity mismatch: {root.name}')
    elif any(r['config'] == 'run file' for r in receipts):
        raise ValueError(f'Missing build integrity record: {root.name}')
    deps = json.loads(files['lake-manifest.json'])['packages']
    pins = {}
    for dep in deps:
        if (dep['type'] != 'git' or not re.fullmatch(r'[0-9a-f]{40}', dep['rev']) or
                not re.fullmatch(r'https://github.com/[\w.-]+/[\w.-]+', dep['url'])):
            raise ValueError(f'Unpinned or nonpublic dependency: {root.name}')
        pins[dep['name']] = dep['rev']
    require = tomllib.loads(files['lakefile.toml'].decode())['require']
    if {d['name']: d['rev'] for d in require} != {'mathlib': pins['mathlib']}:
        raise ValueError(f'Mathlib pin mismatch: {root.name}')
    checkout = root / '.lake/packages/mathlib'
    head = subprocess.check_output(['git', '-C', checkout, 'rev-parse', 'HEAD'], text=True).strip()
    if head != pins['mathlib']:
        raise ValueError(f'Mathlib checkout differs from pin: {root.name}')
    record = dict(project=root.name, accepted=receipts, build_sidecar_matched=recorded.exists(),
                  mathlib_head_at_export=head, sha256=hashes)
    files['receipts.json'] = (json.dumps(record, indent=2) + '\n').encode()
    files['SHA256SUMS'] = ''.join(f'{digest}  {name}\n' for name, digest in hashes.items()).encode()
    return files


def archive(db, rows, workspaces, integrity):
    db.row_factory = sqlite3.Row
    projects = defaultdict(list)
    for row in db.execute('''SELECT project_id,id,mode,status,exit_code,challenge_sha256,solution_sha256,
            started_at,finished_at,kernels_json,log_path FROM verifications
            WHERE status='accepted' AND exit_code=0 ORDER BY project_id,id'''):
        projects[row['project_id']].append(dict(row))
    # Bind a local report to a specific verified root, not just a coincidental slug.
    registered = {pid: (path, lock, json.loads(names)) for pid, path, lock, names in
                  db.execute('SELECT id,workspace_path,challenge_sha256,theorem_names_json FROM projects')
                  if pid in projects}
    eligible = set()
    for row in rows:
        for pid in (projects.keys() & set(re.findall(r'[a-z0-9_-]+', row))) - eligible:
            if not re.fullmatch('[a-z0-9][a-z0-9_-]{0,63}', pid):
                raise ValueError('Unsafe proof project ID')
            if any('.' in name and re.search(rf'(?<![\w.]){re.escape(name)}(?!\w)', row)
                   for name in registered[pid][2]):
                eligible.add(pid)
                continue
            for r in projects[pid]:
                if (any(len(digest) == 64 and digest[:12] in row for digest in
                        (r['challenge_sha256'], r['solution_sha256'])) or
                        re.search(rf'(?:plain|paranoid|comparator|verification|receipt|verify|verified|'
                                  rf'verification_id|`{pid}`)[^\n]{{0,30}}\b{r["id"]}\b', row, re.I)):
                    eligible.add(pid)
                    break
    output = {}
    index = [INDEX]
    for pid in sorted(eligible):
        path, lock, names = registered[pid]
        root = workspaces / pid
        runs = projects[pid]
        if (Path(path) != root or any(r['challenge_sha256'] != lock for r in runs) or
                len({r['solution_sha256'] for r in runs}) != 1):
            raise ValueError(f'Workspace or accepted revision mismatch: {pid}')
        try:
            files = package(root, integrity, names, runs)
        except PrivateMaterial:
            # Never redact hash-bound inputs. The watcher still rejects removal of published files.
            print(f'Withholding {pid}: private material in proof inputs; retrying next scan',
                  file=sys.stderr)
            continue
        output.update({f'{pid}/{name}': data for name, data in files.items()})
        labels = ', '.join(f'{r["mode"]} {r["id"]}' for r in runs)
        index.append(f'| [{pid}]({pid}/) | [Challenge.lean]({pid}/Challenge.lean) | '
                     f'[Main.lean]({pid}/src/Main.lean) | [{labels}]({pid}/receipts.json) |\n')
    output['README.md'] = ''.join(index).encode()
    return output


if __name__ == '__main__':
    data = Path.home() / '.omp/plugin-data'
    board = Path(os.environ.get('OMP_SWARM_DB', data / 'swarm/board.db'))
    ledger = Path(os.environ.get('PROOF_FINDER_DB_PATH', data / 'proof-finder/data.db'))
    with closing(sqlite3.connect(board.resolve().as_uri() + '?mode=ro', uri=True)) as db:
        rows = list(evidence(db, str(Path.cwd())))
    rows.extend(Path('DISCOVERIES.md').read_text().splitlines())
    for log in Path('logs').glob('*.md'):
        if not log.is_symlink():
            rows.extend(log.read_text().splitlines())
    with closing(sqlite3.connect(ledger.resolve().as_uri() + '?mode=ro', uri=True)) as db:
        db.execute('BEGIN')
        files = archive(db, rows, Path.home() / 'proof-finder-workspaces', ledger.parent / 'integrity')
    destination = Path(sys.argv[1])
    destination.mkdir()
    for name, data in files.items():
        path = destination / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
    print(f'Exported {sum(p.endswith("/receipts.json") for p in files)} projects ({len(files)} files)')

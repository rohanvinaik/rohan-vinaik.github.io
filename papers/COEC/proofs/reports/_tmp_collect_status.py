from pathlib import Path
import re, json, subprocess

root = Path('/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs/lean')
results = []
for i in range(1, 26):
    f = root / f'proof_{i:02d}.lean'
    txt = f.read_text(encoding='utf-8', errors='ignore')
    sorry_count = len(re.findall(r'\bsorry\b', txt))
    cmd = ['lake', '-d', str(root), 'build', f'proof_{i:02d}']
    p = subprocess.run(cmd, capture_output=True, text=True)
    ok = p.returncode == 0
    err = ''
    if not ok:
        lines = (p.stdout + '\n' + p.stderr).splitlines()
        errs = [ln for ln in lines if 'error:' in ln][:10]
        err = '\n'.join(errs)
    results.append({
        'id': i,
        'file': f.name,
        'build_ok': ok,
        'sorry_count': sorry_count,
        'error_excerpt': err,
    })

out = Path('/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs/reports/proof_status_snapshot_20260303.json')
out.write_text(json.dumps(results, indent=2), encoding='utf-8')
print(out)
print('ok:', sum(1 for r in results if r['build_ok']))
print('fail:', sum(1 for r in results if not r['build_ok']))
print('with_sorry:', sum(1 for r in results if r['sorry_count'] > 0))

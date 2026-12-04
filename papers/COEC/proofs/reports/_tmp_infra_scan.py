from pathlib import Path
import subprocess, json

root = Path('/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs/lean')

proofs = []
for i in range(1, 26):
    target = f'proof_{i:02d}'
    proc = subprocess.run(['lake', '-d', str(root), 'build', target], capture_output=True, text=True)
    text = proc.stdout + '\n' + proc.stderr
    errors = [line for line in text.splitlines() if 'error:' in line][:8]
    proofs.append({'id': i, 'target': target, 'ok': proc.returncode == 0, 'errors': errors})

phase_files = [
    'combined.COEC_PhaseA_Core',
    'combined.COEC_PhaseB_DynamicsInfoOptimization',
    'combined.COEC_PhaseC_ComputabilityComplexity',
    'combined.COEC_PhaseD_StructuralTopologyCategory',
    'combined.COEC_PhaseE_SecurityMonitoring',
    'combined.COEC_PhaseF_PhysicalInferenceExtensions',
    'combined.COEC_AllProofs_Sequential',
]
combined = []
for target in phase_files:
    proc = subprocess.run(['lake', '-d', str(root), 'build', target], capture_output=True, text=True)
    text = proc.stdout + '\n' + proc.stderr
    errors = [line for line in text.splitlines() if 'error:' in line][:8]
    combined.append({'target': target, 'ok': proc.returncode == 0, 'errors': errors})

result = {
    'proof_ok': sum(1 for x in proofs if x['ok']),
    'proof_fail': sum(1 for x in proofs if not x['ok']),
    'combined_ok': sum(1 for x in combined if x['ok']),
    'combined_fail': sum(1 for x in combined if not x['ok']),
    'proofs': proofs,
    'combined': combined,
}

out = Path('/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs/reports/infra_scan_20260303.json')
out.write_text(json.dumps(result, indent=2), encoding='utf-8')
print(out)
print('proof_ok', result['proof_ok'])
print('proof_fail', result['proof_fail'])
print('combined_ok', result['combined_ok'])
print('combined_fail', result['combined_fail'])

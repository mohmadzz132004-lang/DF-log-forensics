# DF-log-forensics

Educational digital forensics simulation covering failed login attempts, a successful session, and a suspicious file download (`update_check.ps1`) with SHA-256 integrity verification.

## Structure
- `project/verify_evidence.ps1`: Generates sample log evidence and computes SHA-256 hashes.
- `evidence/`: Sample log (`auth_web_sample.log`) and hash manifest (`hashes.sha256`).
- `docs/`: Chain of custody (`chain_of_custody.md`).
- `analysis/`: Extracted IOCs (`iocs.csv`) and screenshots (`screenshots/`).

## Verification
Run from the repository root in PowerShell:
`Get-FileHash .\evidence\auth_web_sample.log -Algorithm SHA256`

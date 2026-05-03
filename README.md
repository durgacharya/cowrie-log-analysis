# Cowrie Log Analysis (Bash + Python)

This project analyzes Cowrie honeypot logs to identify attacker behavior patterns.

## Features
- Top attacker IP detection
- Recon command detection (uname, ifconfig, ps)
- Suspicious activity detection (wget, chmod, rm -rf, /tmp)

## Attack Lifecycle Observed
Recon → Stage → Download → Execute → Cleanup

## Example Findings
- High-volume attacker IPs (200k+ events)
- Repeated payload downloads (gtop.sh)
- Execution from /tmp directories
- Anti-forensics cleanup using rm -rf

## How to Run

```bash
chmod +x analyze.sh
./analyze.sh

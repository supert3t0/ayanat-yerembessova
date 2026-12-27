#!/usr/bin/env bash
set -euo pipefail

WIN_HOST="${WIN_HOST:-10.0.2.4}"
WIN_SSH_USER="${WIN_SSH_USER:-vboxuser}"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/../.." && pwd)"
WIN_SCRIPT="$SCRIPT_DIR/../powershell/login-audit-windows.ps1"
REMOTE_DIR='C:/ProgramData/TengeFlowAutomation'
OUTPUT="$PROJECT_ROOT/login-audit.csv"

command -v ssh >/dev/null || { echo 'OpenSSH client (ssh) is required.' >&2; exit 1; }
command -v scp >/dev/null || { echo 'OpenSSH client (scp) is required.' >&2; exit 1; }
command -v python3 >/dev/null || { echo 'python3 is required.' >&2; exit 1; }
command -v journalctl >/dev/null || { echo 'journalctl is required.' >&2; exit 1; }

# Ask for sudo credentials now, so journal access works.
sudo -v

TMP_WIN="$(mktemp)"
TMP_LINUX="$(mktemp)"
trap 'rm -f "$TMP_WIN" "$TMP_LINUX"' EXIT

# Read successful SSH authentications from the Ubuntu journal (last 30 days).
sudo journalctl -u ssh.service --since '30 days ago' -o json 2>/dev/null > "$TMP_LINUX" || true

# Transfer and run the Windows collector.
ssh "$WIN_SSH_USER@$WIN_HOST" 'powershell.exe -NoProfile -Command "New-Item -ItemType Directory -Force -Path C:\ProgramData\TengeFlowAutomation | Out-Null"' >/dev/null
scp "$WIN_SCRIPT" "$WIN_SSH_USER@$WIN_HOST:$REMOTE_DIR/login-audit-windows.ps1" >/dev/null
ssh "$WIN_SSH_USER@$WIN_HOST" 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File C:\ProgramData\TengeFlowAutomation\login-audit-windows.ps1' > "$TMP_WIN"

python3 - "$OUTPUT" "$TMP_LINUX" "$TMP_WIN" <<'PY'
import csv, json, os, re, sys
from datetime import datetime, timezone

output, linux_file, windows_file = sys.argv[1:]
fields = ['Source', 'Username', 'Computer', 'LoginTime', 'OS', 'SourceIP', 'LogonType']
rows = []

# Ubuntu SSH logins: Accepted password/publickey for USER from IP.
with open(linux_file, encoding='utf-8', errors='replace') as f:
    for line in f:
        try:
            entry = json.loads(line)
        except json.JSONDecodeError:
            continue
        message = entry.get('MESSAGE', '')
        match = re.search(r'Accepted (password|publickey|keyboard-interactive) for (\S+) from (\S+)', message)
        if not match:
            continue
        method, user, ip = match.groups()
        stamp = int(entry.get('__REALTIME_TIMESTAMP', '0')) / 1_000_000
        when = datetime.fromtimestamp(stamp, timezone.utc).isoformat(timespec='seconds')
        rows.append({
            'Source': 'Ubuntu', 'Username': user, 'Computer': entry.get('_HOSTNAME', ''),
            'LoginTime': when, 'OS': 'Ubuntu', 'SourceIP': ip, 'LogonType': 'SSH/' + method
        })

# Windows collector returns JSON array; tolerate an empty result.
with open(windows_file, encoding='utf-8-sig', errors='replace') as f:
    raw = f.read().strip()
if raw:
    data = json.loads(raw)
    if isinstance(data, dict):
        data = [data]
    for item in data or []:
        rows.append({k: item.get(k, '') for k in fields})

# Append only new records; preserve the existing audit history.
existing = set()
if os.path.exists(output):
    with open(output, newline='', encoding='utf-8') as f:
        for row in csv.DictReader(f):
            existing.add(tuple(row.get(k, '') for k in fields))

new_rows = []
for row in rows:
    key = tuple(str(row.get(k, '')) for k in fields)
    if key not in existing:
        existing.add(key)
        new_rows.append({k: str(row.get(k, '')) for k in fields})

write_header = not os.path.exists(output) or os.path.getsize(output) == 0
with open(output, 'a', newline='', encoding='utf-8') as f:
    writer = csv.DictWriter(f, fieldnames=fields)
    if write_header:
        writer.writeheader()
    writer.writerows(new_rows)

print(f'Login audit updated: {output}')
print(f'New events added: {len(new_rows)}')
PY

#!/usr/bin/env bash
# Ubuntu-side onboarding entry point.
# Run from the extracted project folder:
#   ./onboarding-ubuntu.sh <username> <full-name>
#
# This combines the Ubuntu account-creation logic with the SSH/SCP orchestration
# that was previously in onboarding.sh + create-linux-employee.sh.
# It sends create-windows-employee.ps1 to the Windows VM and runs it there.

set -Eeuo pipefail

WIN_HOST="${WIN_HOST:-10.0.2.4}"
WIN_SSH_USER="${WIN_SSH_USER:-vboxuser}"
WIN_GROUP="${WIN_GROUP:-Tenge-Flow}"
LINUX_GROUP="${LINUX_GROUP:-tenge-flow}"
LINUX_HOME_ROOT="${LINUX_HOME_ROOT:-/srv/tenge-flow/users}"
REMOTE_DIR='C:/ProgramData/TengeFlowAutomation'

usage() {
  cat >&2 <<'EOF'
Usage:
  ./onboarding-ubuntu.sh <username> <full-name>

Defaults:
  Windows host: 10.0.2.4
  Windows SSH user: vboxuser
  Linux group: tenge-flow
  Windows group: Tenge-Flow
EOF
  exit 2
}

[[ $# -eq 2 ]] || usage
USERNAME="$1"
FULL_NAME="$2"

[[ "$USERNAME" =~ ^[a-z_][a-z0-9_-]{0,31}$ ]] || {
  echo "Invalid username." >&2
  exit 2
}
[[ "$FULL_NAME" =~ ^[A-Za-z0-9\ .-]{1,80}$ ]] || {
  echo "Full name: use English letters, digits, spaces, dots and hyphens (max 80)." >&2
  exit 2
}

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
WINDOWS_SCRIPT="$SCRIPT_DIR/create-windows-employee.ps1"

command -v ssh >/dev/null || { echo "OpenSSH client (ssh) is required." >&2; exit 1; }
command -v scp >/dev/null || { echo "OpenSSH client (scp) is required." >&2; exit 1; }
[[ -f "$WINDOWS_SCRIPT" ]] || {
  echo "Missing Windows script: $WINDOWS_SCRIPT" >&2
  exit 1
}

echo "=== 1/2: Linux node ==="

if ! getent group "$LINUX_GROUP" >/dev/null; then
  sudo groupadd "$LINUX_GROUP"
  echo "Created Linux group: $LINUX_GROUP"
else
  echo "Linux group already exists: $LINUX_GROUP"
fi

if id "$USERNAME" >/dev/null 2>&1; then
  sudo usermod -g "$LINUX_GROUP" -c "$FULL_NAME" "$USERNAME"
  echo "Linux user already exists: ensured primary group and full name: $USERNAME"
else
  sudo useradd --create-home --shell /bin/bash --gid "$LINUX_GROUP" \
    --comment "$FULL_NAME" "$USERNAME"
  echo "Created Linux user: $USERNAME"
fi

sudo install -d -o "$USERNAME" -g "$LINUX_GROUP" -m 0750 \
  "$LINUX_HOME_ROOT/$USERNAME"

echo "Linux onboarding complete: user=$USERNAME group=$LINUX_GROUP folder=$LINUX_HOME_ROOT/$USERNAME"

echo
echo "=== 2/2: Windows node ==="
echo "Preparing remote folder on $WIN_HOST..."

ssh "$WIN_SSH_USER@$WIN_HOST" \
  'powershell.exe -NoProfile -Command "New-Item -ItemType Directory -Force -Path C:\ProgramData\TengeFlowAutomation | Out-Null"'

scp "$WINDOWS_SCRIPT" \
  "$WIN_SSH_USER@$WIN_HOST:$REMOTE_DIR/create-windows-employee.ps1"

ssh "$WIN_SSH_USER@$WIN_HOST" \
  "powershell.exe -NoProfile -ExecutionPolicy Bypass -File C:\\ProgramData\\TengeFlowAutomation\\create-windows-employee.ps1 -Username $USERNAME -FullName \"$FULL_NAME\" -GroupName $WIN_GROUP"

echo
echo "SUCCESS: $USERNAME was onboarded on Linux and Windows."

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../omarchy-linux-troubleshooter/scripts"
for script in *.sh; do bash -n "$script"; done
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
export HOME="$tmp" CHANGES_DIR="$tmp/state" PATH="$tmp:$PATH"
unset AUDIT_OUT AUDIT_SINCE
export XDG_CONFIG_HOME="$tmp/.config"
stub(){
  printf '#!/bin/bash\n%s\n' "$2" > "$tmp/$1"
  chmod +x "$tmp/$1"
}
reject(){ if "$@" >/dev/null 2>&1; then echo "unexpected success: $*" >&2; exit 1; fi; }
stub omarchy-version 'echo 4.1.0-1'
stub omarchy-version-channel 'echo stable'
stub pacman 'printf "mesa 26.0.1-1\nprivate-app 1.0\nhyprland 0.55.1\n"'
stub systemctl 'echo inactive'
stub wpctl 'echo "Alias: SECRET"'
stub journalctl 'echo "SSID: SECRET"; echo "/home/SECRET/file 10.20.30.40 aa:bb:cc:dd:ee:ff"; exit 7'
stub omarchy-debug 'touch "$HOME/debug-called"'
mkdir -p "$HOME/.config/hypr"
touch "$HOME/.config/hypr/monitors.lua"
AUDIT_SINCE="2026-12-01 12:30" bash audit.sh omarchy audio logs
bash audit.sh omarchy
reports=("$tmp"/audit-*.txt)
[[ ${#reports[@]} == 2 ]]
for report in "${reports[@]}"; do
  [[ $(stat -c %a "$report") == 600 ]]
  grep -q 'present: monitors.lua' "$report"
  grep -qF '[exit 7]' "$report"
  reject grep -Eq 'SECRET|10.20.30.40|aa:bb:cc|private-app' "$report"
done
grep -qF -- '--since "2026-12-01 12:30"' "${reports[@]}"
reject bash audit.sh typo
reject env AUDIT_SINCE='bad; input' bash audit.sh logs
file="$tmp/test config"
echo original > "$file"
reject env AUDIT_OUT="$file" bash audit.sh omarchy
[[ $(cat "$file") == original ]]
bash issue.sh > "$tmp/draft"
grep -qF 'Omarchy 4.1.0-1 (stable)' "$tmp/draft"
grep -qF 'mesa 26.0.1-1' "$tmp/draft"
reject grep -Eq 'private-app|SECRET' "$tmp/draft"
[[ ! -e "$tmp/debug-called" ]]
stub omarchy-version 'echo "SECRET data"'
stub pacman 'exit 1'
bash issue.sh > "$tmp/draft"
grep -q 'Omarchy unknown' "$tmp/draft"
grep -q 'versions unavailable' "$tmp/draft"
reject grep -q SECRET "$tmp/draft"
reject bash changes.sh backup "$file" "$tmp/missing"
bash changes.sh backup "$file"
setid=$(tail -1 "$CHANGES_DIR/changes.log" | cut -d= -f2)
echo edited > "$file"
bash changes.sh backup "$file"
[[ $(find "$CHANGES_DIR/backups" -mindepth 1 -maxdepth 1 -type d | wc -l) == 3 ]]
bash changes.sh restore "$setid" "$file"
[[ $(cat "$file") == original ]]
reject bash changes.sh restore ../ "$file"
echo "Smoke tests passed"

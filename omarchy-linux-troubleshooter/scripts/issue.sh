#!/usr/bin/env bash
# Print an offline draft. Never ingest audit reports, journal text or user config.
set -u
export LC_ALL=C
if (( $# )); then
  echo 'Usage: bash scripts/issue.sh  (prints a Markdown draft to stdout)' >&2
  exit 2
fi

version=$(timeout 5 omarchy-version 2>/dev/null) || version=unknown
[[ $version =~ ^([0-9][a-zA-Z0-9.+:~-]*|dev(\ \([0-9a-f]+\))?)$ ]] || version=unknown
channel=$(timeout 5 omarchy-version-channel 2>/dev/null) || channel=unknown
[[ $channel =~ ^(stable|rc|edge|unknown)(\ /\ (stable|rc|edge|unknown))?$ ]] || channel=unknown
kernel=$(uname -r) || kernel=unknown
[[ $kernel =~ ^[a-zA-Z0-9.+_~-]+$ ]] || kernel=unknown

cat <<DRAFT
**Title** [Component] Describe the observed failure and trigger

## System details
Omarchy $version ($channel), kernel $kernel, [CPU], [GPU], [relevant device]

## What's wrong?
[Describe the impact and frequency, including failures / trials.]

### Steps to reproduce
1. [Starting state, session, power source and relevant overrides]
2. [Exact action]
3. [How to observe the failure]

**Expected** [Expected behavior]

**Actual** [Observed behavior and exact sanitized error]

### Regression and isolation
- Last working / first failing version and date: [unknown]
- Default configuration comparison: [untested]
- Workaround or attempted fixes and results: [none reported]

### Relevant evidence
Installed package versions (keep only relevant lines)
DRAFT
echo '~~~text'
if ! timeout 5 pacman -Q 2>/dev/null | awk '
  NF == 2 && $1 ~ /^(omarchy|omarchy-dev|hyprland|aquamarine|mesa|vulkan-radeon|libdisplay-info|waybar|pipewire|wireplumber|networkmanager|bluez|xdg-desktop-portal-hyprland)$/ &&
  $2 ~ /^[0-9][A-Za-z0-9._+:~-]*$/ {print $1, $2; found=1}
  END {exit !found}'; then
  echo '[versions unavailable]'
fi
echo '~~~'
echo '[Add minimal reviewed log lines around the trigger and matching timestamps.]'
echo 'Draft only. Verify the environment, fill placeholders and review for private data before sharing.' >&2

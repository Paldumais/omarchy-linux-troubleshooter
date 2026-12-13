# Omarchy Linux Troubleshooter

An agent skill for diagnosing Omarchy problems, testing a reversible fix, and preparing a GitHub report when a bug remains. Tuned for the ASUS Vivobook S 14 OLED M5406WA with Ryzen AI 9 365, Radeon 880M and MediaTek MT7922. Hardware hints must be checked against the affected system.

## Ask your agent

- **Fix** — “My MT7922 drops Wi-Fi after resume. Compare the logs before and after sleep, propose one reversible fix and verify it with me.”
- **Report only** — “Since updating Omarchy, my OLED no longer offers HDR. Check for matching issues and draft a comment or new bug report. Leave my settings alone.”
- **Both** — “Waybar stopped launching after yesterday’s update. Help me fix it. If it’s still broken, give me the exact text to post upstream.”

The agent starts with read-only checks. It asks before changing settings and records backups and verification results. A remote agent needs evidence from your laptop. It should never use its own cloud environment as your system details.

## Setup

Clone the repository on the affected machine and open the checkout in your agent.

```bash
git clone https://github.com/Paldumais/omarchy-linux-troubleshooter.git
cd omarchy-linux-troubleshooter/omarchy-linux-troubleshooter
bash scripts/audit.sh --doctor
```

Point your agent at [SKILL.md](omarchy-linux-troubleshooter/SKILL.md) or install the entire inner `omarchy-linux-troubleshooter` folder in its skills directory. Keep scripts and references together. For example, in a chat opened at the repository root, say “Read omarchy-linux-troubleshooter/SKILL.md and use it to diagnose my issue.”

## Collect evidence locally

Run as your regular user inside the affected session, from the inner directory. Choose the relevant command.

```bash
bash scripts/audit.sh omarchy display gpu logs
bash scripts/audit.sh omarchy net power logs
bash scripts/audit.sh omarchy audio
AUDIT_SINCE="$(date -d '10 minutes ago' '+%F %T')" bash scripts/audit.sh omarchy logs
bash scripts/issue.sh
```

Audits write private, unique files under your home directory, falling back to /tmp. An explicit AUDIT_OUT must be a new path. Time filters cover current-boot journal queries. Without a time filter the logs slice also checks the previous boot. See the [symptom guide](omarchy-linux-troubleshooter/references/domains.md).

The offline draft prints selected versions and placeholders. The agent fills in the evidence, checks existing issues when online and follows the [reporting guide](omarchy-linux-troubleshooter/references/reporting.md). Review every excerpt yourself. Redaction is incomplete, especially for IPv6 and free-form logs. No script posts issues or uploads logs.

## Recovery and testing

Use `bash scripts/changes.sh list` to find backup IDs and `bash scripts/changes.sh restore SET_ID FILE` to overwrite a user file with its backup after reviewing the change. The helper refuses root execution. System files need a separate root-controlled backup. Existing timestamp-only backup IDs remain supported.

Run `bash tests/smoke.sh` from the repository root as a regular user on Linux with Bash and GNU coreutils. It uses temporary files and simulated desktop commands. Hardware, desktop behavior and actual fixes still require on-device verification.

# Prepare a handoff

1. Establish the exact trigger, observed result, expected behavior, frequency, earliest known failure and last working state. Distinguish user observations from commands you ran. Keep one symptom per report. Never force a dangerous reproduction.
2. Identify the layer. Compare the effective Omarchy defaults with relevant user overrides for the installed version. Check whether the same failure occurs outside the Omarchy shortcut, wrapper or integration. Avoid resetting a profile. Missing comparisons are unknown. A correlation with an update is a lead.
3. When online, read the [current bug form](https://github.com/omacom/omarchy/blob/HEAD/.github/ISSUE_TEMPLATE/bug.yml) and [routing guidance](https://github.com/omacom/omarchy/blob/HEAD/.github/ISSUE_TEMPLATE/config.yml). Search open and closed issues and relevant PRs in omacom/omarchy by component and sanitized error fragment. Never search with raw logs or identifiers. Read candidate threads, compare triggers, versions and fix status. Cite verified links. If unavailable, state that duplicates or requirements remain unchecked.
4. Choose one outcome.

| Evidence | Deliverable |
|---|---|
| Matching issue | Link it and write a concise comment adding new reproduction details, version boundary, test results or a regression after a fix. Avoid duplicate filings and empty confirmations. |
| Validated Omarchy defect | Give a title and separate copyable **System details** and **What's wrong?** fields for the [bug form](https://github.com/omacom/omarchy/issues/new?template=bug.yml). |
| Unclear, local configuration or support question | Give a short [support](https://omarchy.org/discord) message with symptom, environment, attempted checks and one specific question. Name the missing test for a bug report. |
| Evidence points to another component | Explain why and adapt the draft for its verified tracker. Avoid assigning blame on the basis of one error line. |
| Feature request | Use [Suggestions](https://github.com/omacom/omarchy/discussions/categories/suggestions). |

## Drafting

Use `bash scripts/issue.sh` on the target for a starter or use its structure offline. Fill it yourself from the evidence. Remove template instructions and unused fields. Mark unknowns plainly. Write public drafts in English unless requested otherwise. Explain findings to the user in their language.

Include CPU, GPU, Omarchy version/channel, running kernel, affected packages and relevant hardware only. Distinguish installed and running versions. Give minimal numbered steps, expected vs actual, failures/trials, configuration differences, regression window, and the exact result of each relevant test or rollback. Quote a few timestamped lines in a fenced block. Keep hypotheses separate. Do not invent a reproduction or claim a fix without verification.

The official form requests `omarchy-debug` output if possible. Check the installed implementation before suggesting it. Even `omarchy-debug --print --no-sudo` can write or replace `/tmp/omarchy-debug.log` and expose hostname, packages and journal data. Leave it optional and explain any omission. Never select Upload or attach an unreviewed file.

Review all prose, snippets, links and screenshots for credentials, tokens, private URLs, names, paths, machine IDs, serials, network names, IPs including IPv6, MACs and unrelated data. Use consistent placeholders. Never include the full audit or change log. Return text for review. Publishing requires a separate explicit request.

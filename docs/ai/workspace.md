# Current continuation branch

Use `work/native-forms-continuation-2026-12-29` for native form development. Read [native continuation](native-continuation.md). The migration notes below describe main at setup time and are retained as history. No product or deployment switch was made.

# AI workspace notes

Shared by Claude Code and Codex. Instructions live in [AGENTS.md](../../AGENTS.md); this file holds the context behind them. This repository is public, so keep private context out of it.

## Migration plan (2026-12-29, America/Chicago)

Written before any other migration edit.

1. Branch `chore/ai-workspace-migration` from `main` at `2d4188db69ce9f517126f4d1ca6d0e53e6268821`.
2. Record this plan, the research and the branch map.
3. Add a short `AGENTS.md`, a `CLAUDE.md` that imports it, and credential-free `scripts/agent-setup.sh` and `scripts/agent-check.sh`.
4. Run both scripts, serve the site locally, and record what happened below.
5. Open one migration-only pull request against `main`. The operator reviews and merges.

Not in scope: page, style, script or asset changes; reconciling the backup branches; a package manager, framework or runtime pin; deployment settings.

## Research

- [Claude Code best practices](https://code.claude.com/docs/en/best-practices): keep `CLAUDE.md` short, write down only what the code does not show, and give the agent a check it can run.
- [Claude Code issue 995](https://github.com/anthropics/claude-code/issues/995): developers discuss keeping one shared instruction file and importing it from `CLAUDE.md` instead of duplicating it.
- [Cloudflare Pages GitHub integration](https://developers.cloudflare.com/pages/configuration/git-integration/github-integration/): a commit message that starts with `[CF-Pages-Skip]` skips that deployment.
- [Cloudflare Pages build configuration](https://developers.cloudflare.com/pages/configuration/build-configuration/): a site without a framework needs no build command.
- [Python http.server](https://docs.python.org/3/library/http.server.html): suitable for local preview only; bind it to `127.0.0.1`.

## Branch map (checked 2026-12-29)

| Branch | Commit | Compared with `main` |
| --- | --- | --- |
| `main` | `2d4188db69ce9f517126f4d1ca6d0e53e6268821` | Landing page, quiz and Tally waitlist |
| `backup/ai-workspace-2026-12-29` | `2d4188db69ce9f517126f4d1ca6d0e53e6268821` | Identical |
| `backup/branches-local-2026-11-23/main` | `bfb942f29e0439b272391a33f84ab1d886e9318b` | 1 ahead, 0 behind: repositioned copy and a privacy page |
| `backup/local-2026-11-23` | `66225cc581139390a3d329738cb20b8bba9d36bc` | 2 ahead, 0 behind: contains the commit above plus the native version |

The newest product work is on `backup/local-2026-11-23`, not `main`. It replaces Tally with a native quiz, community form and partner form, and adds Cloudflare Pages Functions, D1 migrations, a developer-only export script and Node tests. It has not been reconciled with `main`. That is a product decision, because its forms need a D1 binding named `TANDEM_DB` in hosting before they can store anything.

## Hosting

Cloudflare Pages is connected to this repository and has deployed a preview for every branch pushed so far, including the backups. Start commit messages with `[CF-Pages-Skip]` when a push or merge should not deploy. The production branch and output directory are set in Cloudflare and have not been confirmed. Assume any file in the repository can be served publicly.

## Check receipt (2026-12-29 America/Chicago, 2026-12-30 UTC)

Linux cloud container, Node 22.24.0, npm 10.9.9, Python 3.13.18. No credentials were used and nothing was submitted.

| Check | Where | Result |
| --- | --- | --- |
| `bash scripts/agent-setup.sh` | migration branch | Passed; nothing to install |
| `bash scripts/agent-check.sh` | migration branch | Passed: script syntax and 16 of 16 local URLs |
| Same check with one image removed | scratch copy | Failed as intended |
| `python3 -m http.server 4173 --bind 127.0.0.1` | migration branch | `/`, `/tandem/` and `/tandem/script.js` returned 200 |
| Chromium page load at 1440 and 390 pixels wide, external hosts blocked | migration branch | Redirect and heading worked, with no script errors |
| `bash scripts/agent-check.sh` | scratch copy of `backup/local-2026-11-23` | Passed: 20 of 20 local URLs and 17 of 17 tests |

Not checked: the live Tally embed, Google Fonts, hosted Pages Functions or D1, email delivery, Windows, and real phones. `main` has no automated tests of its own.

## Deferred

- `README.md` still says `TALLY_FORM_URL` is empty, but it is already set in `tandem/script.js`.
- Decide whether `backup/local-2026-11-23` becomes the active version.

## Continue from here

1. `git fetch origin`, then branch from `main` for small fixes to the current page. To continue the native version, create a new branch from `backup/local-2026-11-23` and leave the backup itself untouched. That branch will not have these agent files until this migration is brought into it.
2. Run `bash scripts/agent-setup.sh` and `bash scripts/agent-check.sh`. On Windows, use Git Bash.
3. Make one change, rerun the check, and open a pull request.
4. Record any new decision or limit in this file.

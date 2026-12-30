# Tandem

Static landing page, archetype quiz and waitlist. Plain HTML, CSS and JavaScript with no build step or dependencies. The site is in `tandem/`; the root `index.html` redirects there.

## Commands

- Setup: `bash scripts/agent-setup.sh` (checks tools, installs nothing on `main`)
- Check: `bash scripts/agent-check.sh` (run before calling work done)
- Preview: `python3 -m http.server 4173 --bind 127.0.0.1`, then open `http://127.0.0.1:4173/tandem/`

## Before changing anything

- Read `docs/ai/workspace.md`. Newer product work is on `backup/local-2026-11-23`, not `main`. Do not merge, rebase or delete any `backup/*` branch without Kelly's decision.
- Use one writer per branch and open a pull request. Kelly or the operator merges.

## Rules

- Pushing any branch can trigger a Cloudflare Pages deployment. Start commit messages, including the merge commit, with `[CF-Pages-Skip]` unless a deployment is wanted.
- The repository is public and its files may be served. Never commit participant data, exports, database IDs, credentials or private business context.
- Do not submit the live Tally form or any Tandem form, run the D1 export or remote migration commands, or send email as a test.
- Do not add a framework, package manager or root runtime pin without being asked.

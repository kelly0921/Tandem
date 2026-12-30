# Native forms continuation

## Plan before setup changes

Create an isolated continuation from the preserved native-work commit `66225cc581139390a3d329738cb20b8bba9d36bc`. Keep the backup and main unchanged. Bring only the five reviewed shared setup/instruction files into this branch, adapt the source description, run setup and all checks, and verify all original application blobs remain identical. This gives either assistant a runnable native branch without switching the deployed product.

Research: [Git worktrees](https://git-scm.com/docs/git-worktree) supports independent working trees; [Cloudflare Pages skip](https://developers.cloudflare.com/pages/configuration/git-integration/github-integration/) separates source pushes from deployments with the existing skip prefix. Native Pages Functions require the documented TANDEM_DB binding and migrations; do not treat a static preview as database acceptance.

## Operating boundary

Branch `work/native-forms-continuation-2026-12-29` is the development starting point for native quiz/community/partner forms. `main` remains canonical for the currently deployed Tally version. Never edit backup branches, merge unrelated work, apply remote migrations, submit participant data or deploy as a setup test. Use a single writer per branch. A release decision and hosted D1 validation are still needed before replacing the Tally version.

## Acceptance receipt

Node 24.24.0, Python local HTTP checks: setup passed with no install; JavaScript syntax, all 20 referenced URLs and all 17 native-form/archetype tests passed. All original tracked application, configuration and asset files exactly match the preserved source commit; only six shared setup/notes files are added. Hosted D1, live submissions, email and deployment remain untested.

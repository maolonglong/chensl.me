# chensl.me

Static Hugo site (no theme, Bear Blog visual style) served by a Cloudflare Worker.

- **Approval**: Pushing to `main` deploys production. Ask before pushing to `main` or editing `wrangler.jsonc`.
- **Architecture**: Static HTML and inline CSS only, with zero client-side JS and chronological archives without taxonomies.
- **Tooling**: Run Hugo via `mise` (pinned version and tasks in `mise.toml`). Run `mise run check` after template, CSS, script, or config changes.
- **AI News**: An unreviewed bot commits `data/news/<YYYY-MM-DD>.json` directly to `main`, triggering deploy. Retract an issue by deleting its JSON file.

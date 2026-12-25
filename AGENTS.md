# chensl.me

Static Hugo site (no theme, Bear Blog visual style) served by a Cloudflare Worker.

- **Approval**: Pushing to `main` deploys production. Ask before pushing to `main` or editing `cloudflare.config.ts` or `wrangler.jsonc`.
- **Architecture**: Static HTML and inline CSS only, with zero client-side JS and chronological archives without taxonomies.
- **Tooling**: Run Hugo via `mise` (pinned version and tasks in `mise.toml`). Run `mise run check` after template, CSS, script, or config changes.
- **Deployment**: Workers Builds publishes Hugo's `public/` directory. Check packaging with `npx cf deploy ./public --dry-run` after `mise run check`. No Cloudflare login is needed.
- **AI News**: An unreviewed bot commits `data/news/<YYYY-MM-DD>.json` directly to `main`, triggering deploy. Retract an issue by deleting its JSON file.

# chensl.me

Personal site and blog, built with Hugo. Run `mise run dev` to preview locally.

To check the production build and test packaging without Cloudflare credentials, run:

```sh
mise run check
npm ci
npx cf deploy ./public --dry-run
```

Cloudflare Workers Builds runs `./build.sh` to build and check `public/`.
Use `npx cf deploy ./public` for `main` and `npx cf previews deploy ./public`
for other branches. Both commands use the build token in Workers Builds.

The favicons, Apple touch icon and social preview image come from
[Bear Blog](https://github.com/HermanMartinus/bearblog/tree/5e4f448ae2d746bac45ac52cd54048475a1a4831/static)
by Herman Martinus and are covered by the [Bear Blog License 2.0](static/bearblog-license.txt).

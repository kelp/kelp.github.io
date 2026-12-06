# tcole.net (Hugo)

## Commands
- `just serve` - local server with drafts (http://localhost:1313)
- `just build` - build into `public/`
- `just new-post "Title"` - new draft in `_posts/`
- `just format` / `just lint` - prettier, 72-char wrap

Hugo version is pinned in `mise.toml`; CI reads the same file.

## Layout
- Posts: `_posts/YYYY-MM-DD-slug.md` (Jekyll naming kept so the
  Bluesky crosspost workflow works). Mounted as the `blog` section.
  Date and slug come from the filename.
- Pages: `content/*.md`. Home intro: `content/_index.md`.
- Templates: `layouts/`. CSS: `assets/css/site.css` (inlined).
- Fonts: system fonts only, stacks in `site.css`. Do not add web
  fonts.

## URLs
- New posts: `/:year/:month/:day/:slug/`. The crosspost script
  builds the same URL; change both together.
- The three 2025 posts keep their Jekyll URLs through `[[cascade]]`
  in `hugo.toml`. Do not remove those entries.
- Feed: `/feed.xml` (Atom).

## Style
- Markdown wrapped at 72 characters. Front matter needs `title`.
- No JavaScript on the site.

## Deployment
Push to `main`. `.github/workflows/hugo.yml` builds and deploys to
GitHub Pages. Other repos (gale, llm-news, vibeutils, webdown) serve
project pages under tcole.net through this repo's custom domain.

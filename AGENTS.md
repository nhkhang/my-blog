# AGENTS.md

Personal blog and portfolio for Klay Nguyen, built with Hugo and the Blowfish theme.
Pushes to `main` deploy to GitHub Pages at https://klaynguyen.com via `.github/workflows/hugo.yml`.

## Commands

- `make theme`: fetch the Blowfish submodule (run once after clone).
- `make serve`: local preview with drafts.
- `make serve-future`: local preview with drafts and future-dated posts.
- `make build`: production build, same as CI (drafts excluded).

## Layout

- `content/posts/`: blog posts, one flat `<slug>.md` file each.
- `content/projects/`: portfolio entries, one `<slug>/index.md` bundle each.
- `config/_default/`: all site config. The root `config.toml` is unused.
- `themes/blowfish/`: git submodule. Do not edit it; override in `layouts/` or `assets/` instead.
- `public/` and `resources/`: build output, gitignored.

## Writing posts

- `content/posts/` is also an Obsidian vault.
  `_templates/post.md` is a Templater template, and `.obsidian/` is vault config.
  Hugo ignores both via `ignoreFiles`.
- New posts follow the template front matter: `title`, `date`, `author: "Klay Nguyen"`, `description`, `tags`, `draft: true`.
- Slugs are lowercase ASCII with hyphens; strip Vietnamese diacritics.
- Do not flip `draft` to `false` or rewrite post prose unless asked.
  Posts are the author's voice.

## Checks

- Run `make build` before committing; it must finish with no errors or warnings.
- Commit messages: `main: <short summary>`, no body.

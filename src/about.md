# About This Hub

A lightweight VitePress portal that groups individual GitHub Pages sites under one clean, dark-themed navigation index.

Updated: `2026-12-05 08:35 UTC`

## Design Principles

- **Quick to scan:** Short pages, plain-English summaries, and direct `https://` links.
- **Minimal setup:** Pure Markdown content with a single VitePress configuration file.
- **Dark mode by default:** Comfortable reading across desktop, tablet, and mobile screens.
- **Built-in local search:** Press `/` or click the search bar to jump straight to any listed site.

## Local Preview (Docker)

Run the included script from the repository root to build and serve the site locally on port `8081`:

```bash
./run.sh
```

Then open `http://localhost:8081/home/`. Stop the container anytime with:

```bash
./run.sh stop
```

## Adding a New Page

1. Add a new feature card to [Home](./index.md).
2. Add a row to the table in [Pages Directory](./pages.md).
3. Run `npm run docs:build` to verify a clean static build before pushing to `main`.

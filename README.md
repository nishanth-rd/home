# Pages Hub (`nishanth-rd/home`)

A minimal, dark-themed VitePress navigation site for published GitHub Pages portals.

## Quick Start (Docker)

```bash
./run.sh
```

Open `http://localhost:8081/home/` in your browser. To stop the container:

```bash
./run.sh stop
```

Override the default port if needed:

```bash
PORT=9000 ./run.sh
```

## Local Development (Node.js 22+)

```bash
npm install
npm run docs:dev
```

Build static output to `src/.vitepress/dist/`:

```bash
npm run docs:build
```

## Structure

- `src/.vitepress/config.mts` — Single VitePress configuration file (`base: '/home/'`, dark theme, local search).
- `src/index.md` — Landing page with quick-launch cards.
- `src/pages.md` — Directory table of published sites.
- `src/about.md` — Design notes and local preview instructions.
- `Dockerfile` & `run.sh` — Multi-stage `node:22-alpine` → `nginx:alpine` container setup.
- `.github/workflows/deploy.yml` — Automated build, validation, and GitHub Pages deployment.

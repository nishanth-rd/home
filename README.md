# Reading Room (`nishanth-rd/home`)

A minimal, dark-themed (`ayu`) mdBook navigation site for published GitHub Pages portals.

## Quick Start

```bash
./run.sh        # Stage build in /tmp and start Docker preview on http://localhost:8081/home/
./run.sh dev    # Serve locally with mdbook using /tmp/home-book as build dir
./run.sh build  # Build static output to /tmp/home-book
./run.sh stop   # Stop the Docker container
```

Override the default port or build directory if needed:

```bash
PORT=9000 ./run.sh
BUILD_DIR=/tmp/custom-home-book ./run.sh build
```

## Direct `mdbook` Usage

```bash
mdbook serve --dest-dir /tmp/home-book --open
mdbook build --dest-dir /tmp/home-book
```

## Structure

- `book.toml` — Minimal mdBook configuration (`ayu` dark theme, `site-url = "/home/"`).
- `src/SUMMARY.md` — Sidebar navigation structure.
- `src/index.md` — Landing page with direct links to published portals.
- `Dockerfile` & `run.sh` — Multi-stage `alpine` (mdBook) → `nginx:alpine` container and WSL-friendly `/tmp` build helper.
- `.github/workflows/deploy.yml` — Automated build, validation, and GitHub Pages deployment.

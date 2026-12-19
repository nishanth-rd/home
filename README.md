# Knowledge Index (`nishanth-rd/home`)

A minimal, dark-themed single-page HTML dashboard linking directly to each repository's `src/01_index.md` source file.

## Quick Start

```bash
./run.sh        # Stage build in /tmp and start Docker preview on http://localhost:8081/home/
./run.sh dev    # Serve locally with Python on http://localhost:8081/
./run.sh build  # Copy static output to /tmp/home-site
./run.sh stop   # Stop the Docker container
```

Override the default port or build directory if needed:

```bash
PORT=9000 ./run.sh
BUILD_DIR=/tmp/custom-home-site ./run.sh build
```

## Structure

- `index.html` — Single self-contained HTML page (dark earth & sage palette, Inter font, responsive tile grid).
- `Dockerfile` & `run.sh` — `nginx:alpine` container and local preview helper.
- `.github/workflows/deploy.yml` — Basic GitHub Pages deployment workflow.

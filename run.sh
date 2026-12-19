#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

IMAGE_NAME="home-portal:latest"
CONTAINER_NAME="home-portal"
PORT="${PORT:-8081}"
BUILD_DIR="${BUILD_DIR:-/tmp/home-site}"
DOCKER_BUILD_DIR="${DOCKER_BUILD_DIR:-/tmp/home-portal-build}"

case "${1:-docker}" in
  stop)
    echo "Stopping ${CONTAINER_NAME}..."
    docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
    echo "Stopped."
    ;;
  build)
    rm -rf "${BUILD_DIR}"
    mkdir -p "${BUILD_DIR}"
    cp index.html "${BUILD_DIR}/index.html"
    echo "Copied static site into ${BUILD_DIR}/"
    ;;
  dev|serve)
    echo "Serving static site on http://localhost:${PORT}/ ..."
    python3 -m http.server "${PORT}" --bind 127.0.0.1
    ;;
  docker|"")
    echo "Staging build context in ${DOCKER_BUILD_DIR}..."
    rm -rf "${DOCKER_BUILD_DIR}"
    mkdir -p "${DOCKER_BUILD_DIR}"
    cp Dockerfile index.html "${DOCKER_BUILD_DIR}/"

    echo "Building ${IMAGE_NAME}..."
    docker build -t "${IMAGE_NAME}" "${DOCKER_BUILD_DIR}"
    rm -rf "${DOCKER_BUILD_DIR}"

    echo "Restarting ${CONTAINER_NAME} on http://localhost:${PORT}/home/ ..."
    docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
    docker run -d \
      --name "${CONTAINER_NAME}" \
      --restart unless-stopped \
      -p "${PORT}:80" \
      "${IMAGE_NAME}" >/dev/null

    echo "Ready: http://localhost:${PORT}/home/"
    echo "To stop: ./run.sh stop"
    ;;
  *)
    echo "Usage: ./run.sh [docker|build|dev|serve|stop]"
    exit 1
    ;;
esac

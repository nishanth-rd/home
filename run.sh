#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="home-portal:latest"
CONTAINER_NAME="home-portal"
PORT="${PORT:-8081}"

if [[ "${1:-}" == "stop" ]]; then
  echo "Stopping ${CONTAINER_NAME}..."
  docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
  echo "Stopped."
  exit 0
fi

echo "Building ${IMAGE_NAME}..."
docker build -t "${IMAGE_NAME}" .

echo "Restarting ${CONTAINER_NAME} on http://localhost:${PORT}/home/ ..."
docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
docker run -d \
  --name "${CONTAINER_NAME}" \
  --restart unless-stopped \
  -p "${PORT}:80" \
  "${IMAGE_NAME}" >/dev/null

echo "Ready: http://localhost:${PORT}/home/"
echo "To stop: ./run.sh stop"

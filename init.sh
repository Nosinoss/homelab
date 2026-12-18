#!/bin/sh

set -eu

echo "Starting homelab setup"

# Check that docker is installed
if ! command -v docker >/dev/null 2>&1; then
  echo "Error: docker is not installed." >&2
  echo "Install it from https://docs.docker.com/engine/install/" >&2
  exit 1
fi

# Check that the docker daemon is running and reachable
if ! docker info >/dev/null 2>&1; then
  echo "Error: cannot connect to the docker daemon." >&2
  echo "Is it running? Try: sudo systemctl start docker" >&2
  echo "If it is, your user may need to be in the docker group, or run this script with sudo." >&2
  exit 1
fi

# Check that docker compose (v2 plugin) is available
if ! docker compose version >/dev/null 2>&1; then
  echo "Error: the 'docker compose' plugin is not installed." >&2
  echo "Install docker-compose-plugin or see https://docs.docker.com/compose/install/" >&2
  exit 1
fi

# Warn if something already listens on port 53 (Pi-hole needs it)
if command -v ss >/dev/null 2>&1 && ss -lntu 2>/dev/null | grep -qE '[:.]53[[:space:]]'; then
  echo "Warning: something is already listening on port 53." >&2
  echo "Pi-hole may fail to start until it is freed." >&2
fi

echo "All dependencies found"

mkdir -p data/pihole
mkdir -p data/unbound

docker compose up -d --build

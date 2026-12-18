#!/bin/sh

set -eu

echo "Starting homelab setup"

mkdir -p data/pihole
mkdir -p data/unbound

docker compose up -d --build

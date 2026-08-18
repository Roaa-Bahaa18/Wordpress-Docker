#!/bin/bash
set -e
echo "Pulling images"
docker compose pull

echo "Creating containers"
docker compose up -d
docker compose ps


#!/bin/bash
set -e

MATERIALIOUS_ROOT="/materialious"
MATERIALIOUS_DATA="${MATERIALIOUS_ROOT}/materialious_data"

echo "[i] cleaning up old data..."
rm -rf "$MATERIALIOUS_DATA"

echo "[i] creating materialious data directory..."
mkdir -p "$MATERIALIOUS_DATA"

INVIDIOUS_URL="${INVIDIOUS_URL:-http://localhost:3000}"

echo "[i] preparing docker-compose with INVIDIOUS_URL=$INVIDIOUS_URL..."
cat /app/docker-compose.yml.template \
	| sed "s#{invidious_url}#$INVIDIOUS_URL#g" \
	> "$MATERIALIOUS_DATA/docker-compose.yml"

cat "$MATERIALIOUS_DATA/docker-compose.yml"

cd "$MATERIALIOUS_DATA"

echo "[i] pulling images"
docker-compose pull
echo "[i] starting materialious docker..."
docker-compose up

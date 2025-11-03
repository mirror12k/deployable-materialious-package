#!/bin/bash
set -e

INVIDIOUS_URL="${INVIDIOUS_URL:-http://localhost:3000}"

echo "[i] preparing docker-compose..."
tmp_dir=$(mktemp -d)
cat docker-compose.yml.template \
	| sed "s#{invidious_url}#$INVIDIOUS_URL#g" \
	> "$tmp_dir/docker-compose.yml"

cat "$tmp_dir/docker-compose.yml"

cd "$tmp_dir"

echo "[i] pulling images"
docker-compose pull
echo "[i] starting materialious docker..."
docker-compose up

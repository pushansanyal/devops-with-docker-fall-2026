#!/bin/sh
set -eu
echo "$DOCKER_PASSWORD" | docker login -u "$DOCKER_USER" --password-stdin
repo=$1
image=$2
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone "$repo" "$tmp/source"
docker build -t "$image" "$tmp/source"
docker push "$image"

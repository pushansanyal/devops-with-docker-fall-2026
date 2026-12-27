#!/bin/sh
set -eu
repo=$1
image=$2
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone "$repo" "$tmp/source"
docker build -t "$image" "$tmp/source"
docker push "$image"

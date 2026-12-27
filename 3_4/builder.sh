#!/bin/sh
set -eu
if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>" >&2
  exit 1
fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
case "$1" in
  https://*) repo="$1" ;;
  *) repo="https://github.com/$1" ;;
esac
git clone "$repo" "$tmp/source"
docker build -t "$2" "$tmp/source"
echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin
docker push "$2"

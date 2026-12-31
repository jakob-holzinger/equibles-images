#!/usr/bin/env bash
# Builds one Equibles image: ./build.sh web|mcp|worker
set -euo pipefail
cd "$(dirname "$0")"

case "${1:-}" in
  web) project=Equibles.Web ;;
  mcp) project=Equibles.Mcp.Server ;;
  worker) project=Equibles.Worker.Host ;;
  *) echo "usage: $0 web|mcp|worker" >&2; exit 2 ;;
esac

commit=$(<EQUIBLES_COMMIT)
image=ghcr.io/jakob-holzinger/equibles-$1:${commit:0:7}
source=$(mktemp -d)
trap 'rm -rf "$source"' EXIT

git init -q "$source"
git -C "$source" fetch -q --depth 1 https://github.com/daniel3303/Equibles.git "$commit"
git -C "$source" checkout -q FETCH_HEAD

# Stops the build if a patch no longer applies.
for patch in patches/*.patch; do
  echo "Applying $patch"
  git -C "$source" apply "$PWD/$patch"
done

docker build \
  --file "$source/src/$project/Dockerfile" \
  --tag "$image" \
  --label org.opencontainers.image.source=https://github.com/jakob-holzinger/equibles-images \
  --label org.opencontainers.image.revision="$commit" \
  --label org.opencontainers.image.licenses=AGPL-3.0-only \
  "$source"

echo "Built $image"

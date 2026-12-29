#!/bin/bash
set -eo pipefail

docker build \
    --target=bookworm \
    --tag "ghcr.io/cfc-servers/steamcmd:$TAG_NAME" \
    --tag ghcr.io/cfc-servers/steamcmd:steam \
    "$GITHUB_WORKSPACE/bookworm"

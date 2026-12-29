#!/bin/bash
set -eo pipefail

base=ghcr.io/cfc-servers/steamcmd

# "0.27.5" -> "0.27"
# "0.27-pre5" -> "0"
parent_minor_version=${TAG_NAME%.*}
if [[ $parent_minor_version != "0" ]]; then
    echo "::warning:: Tagging with parent minor version: $parent_minor_version"
    docker tag "$base:$TAG_NAME" "$base:$parent_minor_version"
    docker tag "$base-slim:$TAG_NAME" "$base-slim:$parent_minor_version"
fi

if [ "$RELEASE" = "true" ]; then
    echo "::warning:: Tagging this release as the latest!"
    docker tag "$base:$TAG_NAME" "$base:latest"
    docker tag "$base-slim:$TAG_NAME" "$base-slim:latest"
fi

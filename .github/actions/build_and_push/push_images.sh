#!/bin/bash
set -eo pipefail

docker push ghcr.io/cfc-servers/steamcmd --all-tags
docker push ghcr.io/cfc-servers/steamcmd-slim --all-tags

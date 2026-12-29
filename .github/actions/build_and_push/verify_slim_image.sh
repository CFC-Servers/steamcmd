#!/bin/bash
set -eo pipefail

image="ghcr.io/cfc-servers/steamcmd-slim:$TAG_NAME"
appinfo_log="$RUNNER_TEMP/steamcmd-appinfo.log"

docker run --rm "$image" /bin/sh -c "id && ls && echo ok | grep ok | head -1"

docker run --rm "$image" /home/steam/steamcmd/steamcmd.sh \
    +login anonymous +app_info_request 4020 +login anonymous +app_info_print 4020 +exit \
    | tee "$appinfo_log"

grep -Eq '^[[:space:]]*"buildid"[[:space:]]+"[0-9]+"[[:space:]]*$' "$appinfo_log"

if grep -Fq "Downloading update" "$appinfo_log"; then
    echo "::error::The freshly built image downloaded a SteamCMD update."
    exit 1
fi

#!/bin/bash
set -eo pipefail

slim_source=steamcmd-slim-source
libraries_file="$RUNNER_TEMP/steamcmd-libraries.txt"
tools_file="$RUNNER_TEMP/steamcmd-tools.txt"

docker build --target=slim-source --tag "$slim_source" "$GITHUB_WORKSPACE/bookworm"

docker run --rm "$slim_source" dpkg-query -L \
    libc6 libc6-i386 libgcc-s1 lib32gcc-s1 libstdc++6 lib32stdc++6 \
    | grep -E "^/usr/lib(32|64|/x86_64-linux-gnu)/[^/]+\.so(\.[0-9]+)*$" \
    > "$libraries_file"

printf "%s\n" \
    bash sh env dirname basename uname \
    cat chmod cp cut date echo find grep gzip head id ln ls mkdir mktemp mv \
    readlink rm sed sleep sort stat tail tar tee touch tr uniq wc xargs \
    > "$tools_file"

"$GITHUB_WORKSPACE/docker-slim" build \
    --target "$slim_source" \
    --http-probe-off \
    --show-clogs --show-blogs \
    --tag "ghcr.io/cfc-servers/steamcmd-slim:$TAG_NAME" \
    --tag ghcr.io/cfc-servers/steamcmd-slim:steam \
    --include-path /home/steam \
    --exclude-pattern "/home/steam/steamcmd/package/*.zip*" \
    --exclude-pattern "/home/steam/**/logs/*" \
    --include-path-file "$libraries_file" \
    --include-path /lib32 \
    --include-path /lib/ld-linux.so.2 \
    --include-path /usr/lib/locale/locale-archive \
    --include-path /etc/group \
    --include-bin /bin/sh \
    --include-exe-file "$tools_file" \
    --cmd "/lib/ld-linux.so.2 --list linux32/steamconsole.so"

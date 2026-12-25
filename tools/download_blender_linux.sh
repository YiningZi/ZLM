#!/usr/bin/env bash
# Download the pinned Linux CI runtime. The mirror must match the same digest.
set -euo pipefail

asset=blender-4.4.3-linux-x64.tar.xz
sha256=8d3be07d2bc412b502c6bfe3cfe3e22195a4164076867da987ce148d73c27946
candidate=$(mktemp ./blender.tar.xz.XXXXXX)
trap 'rm -f -- "$candidate"' EXIT

for base in \
    https://download.blender.org/release/Blender4.4 \
    https://mirrors.ocf.berkeley.edu/blender/release/Blender4.4; do
    printf 'Downloading pinned Blender from %s\n' "$base"
    if curl --fail --location --silent --show-error --retry 2 \
        --connect-timeout 15 --max-time 180 --output "$candidate" "$base/$asset" \
        && printf '%s  %s\n' "$sha256" "$candidate" | sha256sum --check; then
        mv -- "$candidate" blender.tar.xz
        exit 0
    fi
    printf 'Could not download or verify Blender from %s\n' "$base" >&2
done

printf 'No mirror returned the verified Blender build.\n' >&2
exit 1

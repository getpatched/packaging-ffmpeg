#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
printf 'P6\n2 1\n255\n\377\000\000\000\377\000' > "$work/input.ppm"
ffmpeg -nostdin -v error -xerror -i "$work/input.ppm" -frames:v 1 "$work/frame.png"
ffmpeg -nostdin -v error -xerror -i "$work/frame.png" -pix_fmt rgb24 -f rawvideo "$work/raw"
printf '\377\000\000\000\377\000' | cmp - "$work/raw"

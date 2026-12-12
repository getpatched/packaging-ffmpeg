#!/usr/bin/env bash
set -euo pipefail

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

ffmpeg -nostdin -v error -xerror \
  -f lavfi -i sine=frequency=440:sample_rate=8000:duration=0.25 \
  -f s16le -c:a pcm_s16le "$scratch/reference.pcm"
test "$(wc -c < "$scratch/reference.pcm")" -eq 4000

ffmpeg -nostdin -v error -xerror \
  -f s16le -ar 8000 -ac 1 -i "$scratch/reference.pcm" \
  -c:a flac "$scratch/tone.flac"
ffprobe -v error -show_entries stream=codec_name,sample_rate,channels \
  -of default=noprint_wrappers=1 "$scratch/tone.flac" |
  LC_ALL=C sort > "$scratch/stream.txt"
printf '%s\n' 'channels=1' 'codec_name=flac' 'sample_rate=8000' > "$scratch/expected.txt"
diff -u "$scratch/expected.txt" "$scratch/stream.txt"

ffmpeg -nostdin -v error -xerror -i "$scratch/tone.flac" \
  -f s16le -c:a pcm_s16le "$scratch/decoded.pcm"
cmp "$scratch/reference.pcm" "$scratch/decoded.pcm"
echo 'Installed FFmpeg encoded, probed, and decoded FLAC with byte-identical PCM.'

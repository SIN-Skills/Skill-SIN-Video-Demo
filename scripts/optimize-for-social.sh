#!/usr/bin/env bash
set -euo pipefail
# /video-demo — Optimize for Social Media (9:16 vertical)
INPUT="${1:-demo/demo.mp4}"
OUTPUT="${2:-demo/demo_reel.mp4}"

echo "Converting ${INPUT} to 9:16 vertical format..."
ffmpeg -i "$INPUT" -vf "crop=ih*9/16:ih,scale=1080:1920" -c:v libx264 -preset fast -crf 26 "$OUTPUT" 2>/dev/null
echo "✅ Reel: $OUTPUT"

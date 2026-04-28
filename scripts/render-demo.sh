#!/usr/bin/env bash
set -euo pipefail
# /video-demo — Render asciicast to MP4 video
INPUT="${1:-demo/cast.cast}"
NAME=$(basename "$INPUT" .cast)
OUTPUT="demo/${NAME}.mp4"
OUTPUT_GIF="demo/${NAME}.gif"

echo "Converting ${INPUT} to video..."
asciinema-agg "$INPUT" "$OUTPUT_GIF" 2>/dev/null || true

if command -v ffmpeg &> /dev/null; then
  if [ -f "$OUTPUT_GIF" ]; then
    ffmpeg -y -i "$OUTPUT_GIF" -c:v libx264 -preset fast -crf 28 -pix_fmt yuv420p "$OUTPUT" 2>/dev/null
    echo "✅ Video: $OUTPUT"
  fi
else
  echo "⚠️  ffmpeg not installed. GIF saved to $OUTPUT_GIF"
fi

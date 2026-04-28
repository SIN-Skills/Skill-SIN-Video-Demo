#!/usr/bin/env bash
set -euo pipefail
# /video-demo — Record a 30s terminal demo with asciinema
PRODUCT="${1:-coder-SIN-Qwen}"
DURATION="${2:-30}"
OUTPUT="demo/${PRODUCT}_$(date +%Y%m%d).cast"
mkdir -p demo

echo "Recording ${DURATION}s demo for ${PRODUCT}..."
echo "Output: ${OUTPUT}"
echo ""
echo "Commands to run in terminal:"
echo "  1. clear"
echo "  2. node ./index.js 'What are the 3 best features of this project?'"
echo "  3. Wait for answer"
echo "  4. Ctrl+D to stop"
echo ""

asciinema rec "$OUTPUT" --overwrite -c "bash --norc"
echo ""
echo "Recording saved to ${OUTPUT}"
echo ""
echo "To convert to video:"
echo "  asciinema-agg ${OUTPUT} demo/${PRODUCT}.gif"
echo "  Or: ./scripts/render-demo.sh ${OUTPUT}"

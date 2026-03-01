#!/usr/bin/env bash
# extract-claims.sh — Extract transcript from a video URL via summarize CLI
# Usage: extract-claims.sh <URL> [output_file]
#
# Tries multiple strategies in order:
#   1. --extract with --youtube auto (raw transcript)
#   2. --extract with --youtube yt-dlp (alternate backend)
#   3. --length xxl summary (LLM-processed fallback)

set -euo pipefail

URL="${1:?Usage: extract-claims.sh <URL> [output_file]}"
OUTPUT="${2:-/dev/stdout}"

log() { echo "[extract] $*" >&2; }

# Detect if URL is YouTube
is_youtube() {
  case "$1" in
    *youtube.com/*|*youtu.be/*) return 0 ;;
    *) return 1 ;;
  esac
}

YT_FLAG=""
if is_youtube "$URL"; then
  YT_FLAG="--youtube auto"
fi

# Strategy 1: Raw transcript extraction
log "Attempting raw transcript extraction..."
if result=$(summarize "$URL" $YT_FLAG --extract 2>/dev/null); then
  if [ -n "$result" ] && [ "${#result}" -gt 100 ]; then
    log "Success: got ${#result} chars via --extract"
    echo "$result" > "$OUTPUT"
    exit 0
  fi
  log "Extraction returned too little content (${#result} chars)"
fi

# Strategy 2: yt-dlp backend (YouTube only)
if is_youtube "$URL"; then
  log "Trying yt-dlp backend..."
  if result=$(summarize "$URL" --youtube yt-dlp --extract 2>/dev/null); then
    if [ -n "$result" ] && [ "${#result}" -gt 100 ]; then
      log "Success: got ${#result} chars via yt-dlp"
      echo "$result" > "$OUTPUT"
      exit 0
    fi
  fi
fi

# Strategy 3: Full LLM summary (fallback)
log "Transcript extraction failed. Falling back to --length xxl summary..."
if result=$(summarize "$URL" $YT_FLAG --length xxl 2>/dev/null); then
  if [ -n "$result" ] && [ "${#result}" -gt 50 ]; then
    log "Success: got ${#result} chars via xxl summary (note: LLM-processed, not raw transcript)"
    echo "--- NOTE: This is an LLM-generated summary, not a raw transcript. ---"
    echo "--- Some claims may be paraphrased or omitted. Verify against video. ---"
    echo ""
    echo "$result" > "$OUTPUT"
    exit 0
  fi
fi

log "ERROR: All extraction strategies failed for: $URL"
exit 1

#!/usr/bin/env bash
# Upload the site's images and videos in public/ to the Cloudflare R2 bucket behind media.techwarq.space.
# Keys mirror the public/ paths, so "/creative/x.mp4" is served at https://media.techwarq.space/creative/x.mp4.
# Usage: scripts/upload-media.sh [bucket] [file...]   (needs `npx wrangler login` first)
set -euo pipefail
BUCKET="${1:-techwarq-media}"
shift || true
cd "$(dirname "$0")/../public"
if [ "$#" -eq 0 ]; then
  set --
  while IFS= read -r f; do set -- "$@" "${f#./}"; done < <(find . -type f \( -name '*.mp4' -o -name '*.jpg' -o -name '*.jpeg' -o -name '*.png' \) | sort)
fi
for f in "$@"; do
  case "$f" in
    *.mp4) type=video/mp4 ;;
    *.png) type=image/png ;;
    *) type=image/jpeg ;;
  esac
  echo "→ $f"
  npx --yes wrangler r2 object put "$BUCKET/$f" --file "$f" --remote \
    --content-type "$type" --cache-control "public, max-age=31536000, immutable" >/dev/null
done

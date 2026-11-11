// Images and videos are served from R2 (bucket techwarq-media) through Cloudflare's CDN.
// NEXT_PUBLIC_MEDIA_URL overrides it; set it to "" to use the copies in public/.
// Upload new files with scripts/upload-media.sh.
const MEDIA_BASE = (process.env.NEXT_PUBLIC_MEDIA_URL ?? "https://media.techwarq.space").replace(/\/$/, "");

export const media = (path: string) => `${MEDIA_BASE}${path}`;

// Images and videos are served from R2 (bucket techwarq-media).
// Uses the bucket's r2.dev URL until media.techwarq.space is connected; switch back once the DNS move is done.
// NEXT_PUBLIC_MEDIA_URL overrides it; set it to "" to use the copies in public/.
// Upload new files with scripts/upload-media.sh.
const MEDIA_BASE = (process.env.NEXT_PUBLIC_MEDIA_URL ?? "https://pub-e58b0ca5491344649a643bc0eb8e5e0e.r2.dev").replace(/\/$/, "");

export const media = (path: string) => `${MEDIA_BASE}${path}`;

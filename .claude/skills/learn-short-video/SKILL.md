---
name: learn-short-video
description: Use when the user shares an Instagram Reel, TikTok or other short-video URL (not YouTube) and wants it watched and turned into a learned skill under skills/learned/. Downloads with yt-dlp, then runs the vendored `watch` skill with the Gemini engine. For YouTube/Shorts URLs call `watch` directly instead.
---

# learn-short-video

1. Run `bash .claude/skills/learn-short-video/scripts/fetch_and_watch.sh "<url>"`.
2. If it fails, report the exact error (blocked host, login required, private video). Never invent video content. Fall back to asking the user for the caption/transcript.
3. Write the result to `skills/learned/<topic>.md` using the same format as existing files there: source URL, creator, date, method, confidence, summary, money-in/speed score (1-5, judgment), takeaways, open questions. Mark creator income claims as unverified.

Notes
- Needs `yt-dlp` and network access to the video host (and its CDN) in the session's environment.
- Instagram usually requires a logged-in cookies file (`COOKIES_FILE`); cloud IPs are often blocked by TikTok/Instagram.
- Personal research only. Do not republish downloaded clips. Delete downloads afterwards (they live in the temp dir, not the repo).

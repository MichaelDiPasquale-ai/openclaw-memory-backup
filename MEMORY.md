# MEMORY.md

## Core Profile
- Human: Michael
- Timezone: Australia/Melbourne
- Working style preference: explicit confirmation before outbound actions or approvals.

## Work Context
- Electrician with significant air-conditioning work.
- Family business with brother Daniel.
- Team: Michael, Daniel (brother), Samantha (sister), and employees Sash + James.
- Second business: Andout (cosmetic home renovations for resale).

## Systems
- Jeff Williams Building Services: Monday + Tradify.
- Arcibuilt and private work: Google Drive + Tradify.
- Tradify is accessible in the controlled automation browser session (host profile: openclaw).
- Monday (`elecairservices`) is accessible in the controlled automation browser session.

## Operational Lessons
- 2026-03-25: OpenClaw suffered auth + config corruption (`~/.openclaw/openclaw.json` parse failure) and a mangled workspace path in session metadata.
- Recovery worked by restoring `openclaw.json` from `openclaw.json.bak` and restarting gateway.
- Preserve setup continuity via immediate memory writes and git snapshots after major setup changes.

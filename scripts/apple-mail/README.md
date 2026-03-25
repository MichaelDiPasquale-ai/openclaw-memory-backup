# Apple Mail Bridge (Local)

Local AppleScript/JXA helpers so OpenClaw can work with Apple Mail.

## Scripts
- `mail_unread.sh` — list unread messages (latest first)
- `mail_search.sh <query>` — search subject/sender/body snippet
- `mail_draft.sh "to@example.com" "Subject" "Body..."` — create draft only
- `mail_send_draft.sh "Subject contains"` — send matching draft (manual confirmation expected)

## Notes
- First run may prompt for macOS Automation permission (Terminal/OpenClaw controlling Mail).
- Keep sends confirmation-gated in workflow.

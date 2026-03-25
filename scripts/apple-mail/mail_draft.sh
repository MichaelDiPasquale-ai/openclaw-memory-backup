#!/usr/bin/env bash
set -euo pipefail

TO="${1:-}"
SUBJECT="${2:-}"
BODY="${3:-}"

if [[ -z "$TO" || -z "$SUBJECT" ]]; then
  echo "Usage: $0 \"to@example.com\" \"Subject\" \"Body\"" >&2
  exit 1
fi

osascript -l JavaScript - "$TO" "$SUBJECT" "$BODY" <<'JXA'
ObjC.import('Foundation')
const args = $.NSProcessInfo.processInfo.arguments
const to = String(args.objectAtIndex(4))
const subject = String(args.objectAtIndex(5))
const body = String(args.objectAtIndex(6) || '')

const Mail = Application('Mail')
const msg = Mail.OutgoingMessage().make()
msg.subject = subject
msg.content = body
msg.visible = true
Mail.outgoingMessages.push(msg)
msg.toRecipients.push(Mail.ToRecipient({address: to}))
console.log(JSON.stringify({ok:true, action:'draft_created', to, subject}))
JXA

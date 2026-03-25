#!/usr/bin/env bash
set -euo pipefail

QUERY="${1:-}"
if [[ -z "$QUERY" ]]; then
  echo "Usage: $0 <query>" >&2
  exit 1
fi

osascript -l JavaScript - "$QUERY" <<'JXA'
ObjC.import('Foundation')
const q = String($.NSProcessInfo.processInfo.arguments.objectAtIndex(4)).toLowerCase()
const Mail = Application('Mail')
const out = []

for (let mbox of Mail.mailboxes()) {
  let msgs = []
  try { msgs = mbox.messages() } catch (e) { continue }
  for (let m of msgs) {
    const subj = (m.subject() || '')
    const sender = (m.sender() || '')
    const content = (m.content() || '')
    const hay = (subj + ' ' + sender + ' ' + content).toLowerCase()
    if (hay.includes(q)) {
      out.push({
        mailbox: mbox.name(),
        subject: subj,
        sender,
        dateSent: String(m.dateSent()),
        messageId: m.messageId()
      })
      if (out.length >= 50) break
    }
  }
  if (out.length >= 50) break
}
console.log(JSON.stringify(out, null, 2))
JXA

#!/usr/bin/env bash
set -euo pipefail

LIMIT="${1:-20}"
osascript -l JavaScript - "$LIMIT" <<'JXA'
ObjC.import('Foundation')
const limit = parseInt($.NSProcessInfo.processInfo.arguments.objectAtIndex(4)) || 20
const Mail = Application('Mail')
Mail.includeStandardAdditions = true

const out = []
const accounts = Mail.accounts()
for (let a of accounts) {
  const inbox = a.mailboxes.byName('INBOX')
  let msgs = []
  try { msgs = inbox.messages.whose({readStatus: false})() } catch (e) { msgs = [] }
  for (let m of msgs) {
    out.push({
      account: a.name(),
      subject: m.subject(),
      sender: m.sender(),
      dateSent: String(m.dateSent()),
      messageId: m.messageId()
    })
  }
}
out.sort((x,y)=> new Date(y.dateSent) - new Date(x.dateSent))
console.log(JSON.stringify(out.slice(0, limit), null, 2))
JXA

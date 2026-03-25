#!/usr/bin/env bash
set -euo pipefail

MATCH_SUBJECT="${1:-}"
if [[ -z "$MATCH_SUBJECT" ]]; then
  echo "Usage: $0 \"subject contains\"" >&2
  exit 1
fi

osascript -l JavaScript - "$MATCH_SUBJECT" <<'JXA'
ObjC.import('Foundation')
const needle = String($.NSProcessInfo.processInfo.arguments.objectAtIndex(4)).toLowerCase()
const Mail = Application('Mail')

let sent = false
for (const m of Mail.outgoingMessages()) {
  const subj = (m.subject() || '').toLowerCase()
  if (subj.includes(needle)) {
    m.send()
    sent = true
    console.log(JSON.stringify({ok:true, action:'sent', subject:m.subject()}))
    break
  }
}
if (!sent) console.log(JSON.stringify({ok:false, error:'no matching draft'}))
JXA

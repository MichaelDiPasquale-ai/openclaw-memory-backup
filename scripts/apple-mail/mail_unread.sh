#!/usr/bin/env bash
set -euo pipefail

LIMIT="${1:-20}"

osascript -l JavaScript <<JXA
ObjC.import('Foundation');
const limit = Number("$LIMIT") || 20;
const Mail = Application('Mail');
Mail.includeStandardAdditions = true;

const out = [];
const accounts = Mail.accounts();

for (const a of accounts) {
let inbox;
try { inbox = a.mailboxes.byName('INBOX'); } catch (e) { continue; }

let msgs = [];
try { msgs = inbox.messages.whose({readStatus: false})(); } catch (e) { msgs = []; }

for (const m of msgs) {
out.push({
account: a.name(),
subject: m.subject() || "",
sender: m.sender() || "",
dateSent: String(m.dateSent()),
messageId: m.messageId() || ""
});
}
}

out.sort((x, y) => new Date(y.dateSent) - new Date(x.dateSent));
const trimmed = out.slice(0, limit);
console.log(JSON.stringify(trimmed, null, 2));
JXA

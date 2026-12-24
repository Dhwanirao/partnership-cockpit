#!/usr/bin/env bash
# Scaffold an empty partnerships cockpit. Never overwrites existing files.
# Usage: scaffold.sh <target-dir>
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: $0 <target-dir>" >&2
  exit 1
fi

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
T="$SKILL_DIR/templates"
DEST="$1"

mkdir -p "$DEST"/{raw-sources,target-accounts,outreach/drafts,cockpit/weekly-reviews}
mkdir -p "$DEST"/wiki/{01-Company-context,02-Partnerships,03-Revenue,04-Stakeholders,05-Meetings,06-Strategy,07-Execution}

put() { # put <template> <dest>
  if [ -e "$2" ]; then
    echo "skip (exists): $2"
  else
    cp "$1" "$2"
    echo "created:       $2"
  fi
}

put "$T/CLAUDE.md"                         "$DEST/CLAUDE.md"
put "$T/user.md"                           "$DEST/user.md"
put "$T/soul.md"                           "$DEST/soul.md"
put "$T/anti-ai-style.md"                  "$DEST/anti-ai-style.md"
put "$T/wiki/index.md"                     "$DEST/wiki/index.md"
put "$T/wiki/log.md"                       "$DEST/wiki/log.md"
put "$T/wiki/partner-note.md"              "$DEST/wiki/02-Partnerships/_partner-note.template.md"
put "$T/target-accounts-master-list.csv"   "$DEST/target-accounts/master-list.csv"
put "$T/account-brief.md"                  "$DEST/target-accounts/_account-brief.template.md"
put "$T/contact-log.csv"                   "$DEST/outreach/contact-log.csv"
put "$T/pipeline-brief.config.md"          "$DEST/cockpit/pipeline-brief.config.md"
put "$T/weekly-review.md"                  "$DEST/cockpit/weekly-reviews/_weekly-review.template.md"

echo "Done. Cockpit scaffolded at: $DEST"

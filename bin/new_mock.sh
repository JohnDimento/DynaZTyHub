#!/usr/bin/env bash

set -e

slug="$*"

[ -z "$slug" ] && echo "usage: bin/new_mock.sh 2026-early-top24" && exit 1

date=$(date +%F)

file="mocks/${date}-${slug}.md"

mkdir -p mocks

cat > "$file" <<EOF
---
title: "$(echo "$slug" | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g')"
date: ${date}
class_year: 2026
rounds:
  - number: 1
    picks:
      - { overall: 1, team: "Team A", player: "Player Name", pos: "QB", note: "" }
---

One paragraph on approach & notes.
EOF

echo "Created $file"



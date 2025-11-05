#!/usr/bin/env bash

set -e

slug="$*"

[ -z "$slug" ] && echo "usage: bin/new_ranking.sh 2026-overall" && exit 1

date=$(date +%F)

file="rankings/${date}-${slug}.md"

mkdir -p rankings

cat > "$file" <<EOF
---
title: "$(echo "$slug" | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g')"
date: ${date}
class_year: 2026
tiers:
  - name: "Tier 1"
    items:
      - { player: "Player Name", pos: "WR", note: "" }
---

Methodology note.
EOF

echo "Created $file"



#!/usr/bin/env bash

set -e

slug="$*"

[ -z "$slug" ] && echo "usage: bin/new_news.sh hawgs-land-cousins" && exit 1

date=$(date +%F)

file="news/${date}-${slug}.md"

mkdir -p news

cat > "$file" <<EOF
---
title: "$(echo "$slug" | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g')"
date: ${date}
tags: [news]
cover:
---

Write your news here.
EOF

echo "Created $file"



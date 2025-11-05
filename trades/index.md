---
layout: default
title: Trades
---

# Trades

<ul>
{% for post in site.trades reversed %}
  <li><a href="{{ post.url | relative_url }}">{{ post.title }}</a> — {{ post.date | date: "%b %d, %Y" }}</li>
{% endfor %}
</ul>



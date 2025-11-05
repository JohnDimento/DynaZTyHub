---
layout: default
title: Home
---

# Adrian Charania — Dynasty Hub

Welcome to the home for dynasty news, mock drafts, rookie rankings, trades, tweets, and DynaZTy stats.

## Latest News

<ul>
{% assign latest_news = site.news | sort: 'date' | reverse | slice: 0,5 %}
{% for post in latest_news %}
  <li><a href="{{ post.url | relative_url }}">{{ post.title }}</a> — {{ post.date | date: "%b %d, %Y" }}</li>
{% endfor %}
</ul>

## Featured

- [Rankings]({{ '/rankings/' | relative_url }}) · [Mocks]({{ '/mocks/' | relative_url }}) · [Trades]({{ '/trades/' | relative_url }}) · [Tweets]({{ '/tweets/' | relative_url }}) · [Stats]({{ '/stats/' | relative_url }})



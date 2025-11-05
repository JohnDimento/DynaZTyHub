---
layout: default
title: News
---

# News

<ul>
{% for post in site.news reversed %}
  <li><a href="{{ post.url | relative_url }}">{{ post.title }}</a> — {{ post.date | date: "%b %d, %Y" }}</li>
{% endfor %}
</ul>



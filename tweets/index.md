---
layout: default
title: Tweets
---

# Tweets

<ul>
{% for post in site.tweets reversed %}
  <li><a href="{{ post.url | relative_url }}">{{ post.title }}</a> — {{ post.date | date: "%b %d, %Y" }}</li>
{% endfor %}
</ul>



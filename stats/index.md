---
layout: default
title: DynaZTy Stats
---

# Leaders

<ul>
{% for p in site.data.leaders %}
  <li>{{ p.name }} — {{ p.stat }}: {{ p.value }}</li>
{% endfor %}
</ul>

# Standings

<table>
  <thead><tr><th>Team</th><th>W</th><th>L</th><th>PF</th><th>PA</th></tr></thead>
  <tbody>
  {% for t in site.data.standings %}
    <tr><td>{{ t.team }}</td><td>{{ t.w }}</td><td>{{ t.l }}</td><td>{{ t.pf }}</td><td>{{ t.pa }}</td></tr>
  {% endfor %}
  </tbody>
</table>



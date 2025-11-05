---
layout: default
title: Rookie Rankings
---

<div class="rankings-container">
  <div class="rankings-header">
    <h1>Rookie Rankings</h1>
    <div class="rankings-filters">
      <label for="year-filter">Year:</label>
      <select id="year-filter" class="filter-select">
        <option value="all">All Years</option>
        <option value="2026" selected>2026</option>
        <option value="2025">2025</option>
      </select>
      
      <label for="position-filter">Position:</label>
      <select id="position-filter" class="filter-select">
        <option value="all" selected>Overall</option>
        <option value="QB">QB</option>
        <option value="RB">RB</option>
        <option value="WR">WR</option>
        <option value="TE">TE</option>
      </select>
    </div>
    
    <div class="rankings-info">
      <span id="display-info">Showing: <strong>2026</strong> · <strong>Overall</strong></span>
      {% assign latest_ranking = site.rankings | sort: 'date' | reverse | first %}
      {% if latest_ranking %}
      <a href="{{ latest_ranking.url | relative_url }}" class="writeup-link">Read Full Write-up →</a>
      {% endif %}
    </div>
  </div>

  <div class="rankings-table-container">
    <table id="rankings-table" class="rankings-table">
      <thead>
        <tr>
          <th class="rank-col">Rank</th>
          <th class="player-col">Player</th>
          <th class="position-col">Pos</th>
          <th class="tier-col">Tier</th>
          <th class="class-col">Class</th>
          <th class="note-col">Notes</th>
        </tr>
      </thead>
      <tbody id="rankings-tbody">
        <!-- Data will be filtered by JavaScript -->
      </tbody>
    </table>
  </div>

  <div class="rankings-list">
    <h2>All Rankings</h2>
    <ul>
      {% for post in site.rankings reversed %}
        <li><a href="{{ post.url | relative_url }}">{{ post.title }}</a> — {{ post.date | date: "%b %d, %Y" }}</li>
      {% endfor %}
    </ul>
  </div>
</div>

<script>
(function() {
  // Sample ranking data
  const rankingsData = [
    // 2026 Class
    { rank: 1, player: "Caleb Williams", position: "QB", tier: "Tier 1", class: 2026, note: "Elite arm talent, mobility" },
    { rank: 2, player: "Marvin Harrison Jr.", position: "WR", tier: "Tier 1", class: 2026, note: "Alpha receiver traits" },
    { rank: 3, player: "Malik Nabers", position: "WR", tier: "Tier 1", class: 2026, note: "Explosive playmaker" },
    { rank: 4, player: "Rome Odunze", position: "WR", tier: "Tier 1", class: 2026, note: "Complete skill set" },
    { rank: 5, player: "Brock Bowers", position: "TE", tier: "Tier 1", class: 2026, note: "Generational TE talent" },
    { rank: 6, player: "Jayden Daniels", position: "QB", tier: "Tier 2", class: 2026, note: "Konami code upside" },
    { rank: 7, player: "Keon Coleman", position: "WR", tier: "Tier 2", class: 2026, note: "Physical red zone threat" },
    { rank: 8, player: "Adonai Mitchell", position: "WR", tier: "Tier 2", class: 2026, note: "Route technician" },
    { rank: 9, player: "Blake Corum", position: "RB", tier: "Tier 2", class: 2026, note: "Elite vision, NFL-ready" },
    { rank: 10, player: "Jonathon Brooks", position: "RB", tier: "Tier 2", class: 2026, note: "Three-down back potential" },
    { rank: 11, player: "Xavier Worthy", position: "WR", tier: "Tier 2", class: 2026, note: "Speed kills" },
    { rank: 12, player: "Bo Nix", position: "QB", tier: "Tier 2", class: 2026, note: "High floor, safe pick" },
    { rank: 13, player: "Trey Benson", position: "RB", tier: "Tier 2", class: 2026, note: "Power-speed combo" },
    { rank: 14, player: "Brian Thomas Jr.", position: "WR", tier: "Tier 3", class: 2026, note: "Size-speed mismatch" },
    { rank: 15, player: "Ja'Tavion Sanders", position: "TE", tier: "Tier 3", class: 2026, note: "Athletic receiving TE" },
    
    // 2025 Class
    { rank: 1, player: "C.J. Stroud", position: "QB", tier: "Tier 1", class: 2025, note: "Pro-ready accuracy" },
    { rank: 2, player: "Bijan Robinson", position: "RB", tier: "Tier 1", class: 2025, note: "Elite three-down back" },
    { rank: 3, player: "Jaxon Smith-Njigba", position: "WR", tier: "Tier 1", class: 2025, note: "Route precision" },
    { rank: 4, player: "Jahmyr Gibbs", position: "RB", tier: "Tier 1", class: 2025, note: "Dynamic playmaker" },
    { rank: 5, player: "Jordan Addison", position: "WR", tier: "Tier 1", class: 2025, note: "Consistent production" },
    { rank: 6, player: "Quentin Johnston", position: "WR", tier: "Tier 2", class: 2025, note: "Size-speed combo" },
    { rank: 7, player: "Zay Flowers", position: "WR", tier: "Tier 2", class: 2025, note: "YAC specialist" },
    { rank: 8, player: "Anthony Richardson", position: "QB", tier: "Tier 2", class: 2025, note: "Elite rushing upside" },
    { rank: 9, player: "Dalton Kincaid", position: "TE", tier: "Tier 2", class: 2025, note: "Receiving threat" },
    { rank: 10, player: "Zach Charbonnet", position: "RB", tier: "Tier 2", class: 2025, note: "Workhorse potential" },
    { rank: 11, player: "Michael Mayer", position: "TE", tier: "Tier 2", class: 2025, note: "Complete TE" },
    { rank: 12, player: "Hendon Hooker", position: "QB", tier: "Tier 3", class: 2025, note: "Developmental upside" },
    { rank: 13, player: "Rashee Rice", position: "WR", tier: "Tier 3", class: 2025, note: "Breakout candidate" },
    { rank: 14, player: "Sam LaPorta", position: "TE", tier: "Tier 3", class: 2025, note: "Athletic mismatch" },
    { rank: 15, player: "Roschon Johnson", position: "RB", tier: "Tier 3", class: 2025, note: "Power runner" }
  ];

  // Position colors
  const positionColors = {
    'QB': { bg: '#e3f2fd', border: '#2196f3', icon: '🏈' },
    'RB': { bg: '#ffebee', border: '#f44336', icon: '🏃' },
    'WR': { bg: '#e8f5e9', border: '#4caf50', icon: '👋' },
    'TE': { bg: '#f3e5f5', border: '#9c27b0', icon: '🤲' }
  };

  // DOM elements
  const yearFilter = document.getElementById('year-filter');
  const positionFilter = document.getElementById('position-filter');
  const displayInfo = document.getElementById('display-info');
  const tbody = document.getElementById('rankings-tbody');

  // Filter function
  function filterRankings() {
    const year = yearFilter.value;
    const position = positionFilter.value;
    
    // Update display info
    const yearText = year === 'all' ? 'All Years' : year;
    const posText = position === 'all' ? 'Overall' : position;
    displayInfo.innerHTML = `Showing: <strong>${yearText}</strong> · <strong>${posText}</strong>`;
    
    // Filter data
    let filtered = rankingsData.filter(item => {
      const yearMatch = year === 'all' || item.class == year;
      const posMatch = position === 'all' || item.position === position;
      return yearMatch && posMatch;
    });
    
    // Sort by rank within filtered results
    filtered.sort((a, b) => {
      if (a.class !== b.class) return b.class - a.class;
      return a.rank - b.rank;
    });
    
    // Re-rank filtered results
    filtered = filtered.map((item, index) => ({
      ...item,
      displayRank: index + 1
    }));
    
    // Render table
    renderTable(filtered);
  }

  // Render table rows
  function renderTable(data) {
    if (data.length === 0) {
      tbody.innerHTML = '<tr><td colspan="6" class="no-results">No rankings found for selected filters.</td></tr>';
      return;
    }
    
    tbody.innerHTML = data.map((item, index) => {
      const posColor = positionColors[item.position];
      const isEven = index % 2 === 0;
      
      return `
        <tr class="${isEven ? 'even' : 'odd'}" data-position="${item.position}">
          <td class="rank-col">${item.displayRank}</td>
          <td class="player-col"><strong>${item.player}</strong></td>
          <td class="position-col">
            <span class="position-badge" style="background: ${posColor.bg}; border-color: ${posColor.border}">
              ${posColor.icon} ${item.position}
            </span>
          </td>
          <td class="tier-col">${item.tier}</td>
          <td class="class-col">${item.class}</td>
          <td class="note-col">${item.note}</td>
        </tr>
      `;
    }).join('');
  }

  // Event listeners
  yearFilter.addEventListener('change', filterRankings);
  positionFilter.addEventListener('change', filterRankings);

  // Initial render
  filterRankings();
})();
</script>

<style>
.rankings-container {
  max-width: 1200px;
  margin: 0 auto;
}

.rankings-header {
  margin-bottom: 2rem;
  padding-bottom: 1rem;
  border-bottom: 2px solid #0b0f1a;
}

.rankings-header h1 {
  margin: 0 0 1rem 0;
  font-size: 2rem;
  font-weight: 800;
}

.rankings-filters {
  display: flex;
  gap: 1rem;
  align-items: center;
  margin-bottom: 1rem;
  flex-wrap: wrap;
}

.rankings-filters label {
  font-weight: 600;
  color: #333;
}

.filter-select {
  padding: 0.5rem 1rem;
  border: 2px solid #0b0f1a;
  border-radius: 6px;
  font-size: 1rem;
  font-weight: 600;
  background: white;
  cursor: pointer;
  transition: all 0.2s;
  min-width: 140px;
}

.filter-select:hover {
  border-color: #4caf50;
  background: #f9f9f9;
}

.filter-select:focus {
  outline: none;
  border-color: #4caf50;
  box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
}

.rankings-info {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 1rem;
  padding: 0.75rem;
  background: #f5f5f5;
  border-radius: 6px;
  flex-wrap: wrap;
  gap: 1rem;
}

.rankings-info strong {
  color: #0b0f1a;
}

.writeup-link {
  color: #4caf50;
  text-decoration: none;
  font-weight: 600;
  transition: color 0.2s;
}

.writeup-link:hover {
  color: #388e3c;
  text-decoration: underline;
}

.rankings-table-container {
  overflow-x: auto;
  margin: 2rem 0;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.rankings-table {
  width: 100%;
  border-collapse: collapse;
  background: white;
  font-size: 0.95rem;
}

.rankings-table thead {
  position: sticky;
  top: 0;
  z-index: 10;
}

.rankings-table thead tr {
  background: #0b0f1a;
  color: white;
}

.rankings-table th {
  padding: 1rem;
  text-align: left;
  font-weight: 700;
  text-transform: uppercase;
  font-size: 0.85rem;
  letter-spacing: 0.5px;
  border-bottom: 3px solid #4caf50;
}

.rankings-table th.rank-col {
  width: 60px;
  text-align: center;
}

.rankings-table th.player-col {
  width: 200px;
}

.rankings-table th.position-col {
  width: 100px;
}

.rankings-table th.tier-col {
  width: 100px;
}

.rankings-table th.class-col {
  width: 80px;
  text-align: center;
}

.rankings-table th.note-col {
  width: auto;
}

.rankings-table tbody tr {
  border-bottom: 1px solid #e0e0e0;
  transition: background 0.2s;
}

.rankings-table tbody tr.even {
  background: #ffffff;
}

.rankings-table tbody tr.odd {
  background: #f9f9f9;
}

.rankings-table tbody tr:hover {
  background: #f0f0f0;
  transform: scale(1.001);
  box-shadow: 0 2px 4px rgba(0,0,0,0.05);
}

.rankings-table td {
  padding: 1rem;
  vertical-align: middle;
}

.rankings-table td.rank-col {
  text-align: center;
  font-weight: 700;
  font-size: 1.1rem;
  color: #0b0f1a;
}

.rankings-table td.player-col strong {
  font-size: 1rem;
  color: #0b0f1a;
}

.position-badge {
  display: inline-block;
  padding: 0.35rem 0.75rem;
  border-radius: 20px;
  border: 2px solid;
  font-weight: 700;
  font-size: 0.85rem;
  white-space: nowrap;
}

.rankings-table td.tier-col {
  font-weight: 600;
  color: #555;
}

.rankings-table td.class-col {
  text-align: center;
  font-weight: 600;
  color: #777;
}

.rankings-table td.note-col {
  color: #666;
  font-style: italic;
}

.no-results {
  text-align: center;
  padding: 3rem !important;
  color: #999;
  font-style: italic;
}

.rankings-list {
  margin-top: 3rem;
  padding-top: 2rem;
  border-top: 2px solid #e0e0e0;
}

.rankings-list h2 {
  margin-bottom: 1rem;
  font-size: 1.5rem;
}

.rankings-list ul {
  list-style: none;
  padding: 0;
}

.rankings-list li {
  padding: 0.5rem 0;
  border-bottom: 1px solid #f0f0f0;
}

.rankings-list li:last-child {
  border-bottom: none;
}

.rankings-list a {
  color: #4caf50;
  text-decoration: none;
  font-weight: 600;
}

.rankings-list a:hover {
  text-decoration: underline;
}

@media (max-width: 768px) {
  .rankings-header h1 {
    font-size: 1.5rem;
  }
  
  .rankings-filters {
    flex-direction: column;
    align-items: stretch;
  }
  
  .filter-select {
    width: 100%;
  }
  
  .rankings-info {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .rankings-table {
    font-size: 0.85rem;
  }
  
  .rankings-table th,
  .rankings-table td {
    padding: 0.75rem 0.5rem;
  }
  
  .rankings-table th.player-col,
  .rankings-table td.player-col {
    min-width: 150px;
  }
}
</style>

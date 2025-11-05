---
layout: default
title: Mock Drafts
---

<div class="mocks-container">
  <div class="mocks-header">
    <h1>Mock Drafts</h1>
    <div class="mocks-filters">
      <label for="year-filter">Year:</label>
      <select id="year-filter" class="filter-select">
        <option value="all" selected>All Years</option>
        {% assign years = site.mocks | map: 'class_year' | uniq | compact | sort | reverse %}
        {% for year in years %}
        <option value="{{ year }}">{{ year }}</option>
        {% endfor %}
      </select>
      
      <label for="mock-filter">Mock:</label>
      <select id="mock-filter" class="filter-select">
        <option value="all" selected>All Mocks</option>
        {% assign sorted_mocks = site.mocks | sort: 'date' | reverse %}
        {% for mock in sorted_mocks %}
        <option value="{{ mock.name | default: mock.title | slugify }}" data-year="{{ mock.class_year }}">
          {{ mock.title }}
        </option>
        {% endfor %}
      </select>
    </div>
    
    <div class="mocks-info">
      <span id="display-info">Showing: <strong>All Years</strong> · <strong>All Mocks</strong></span>
    </div>
  </div>

  <div id="mocks-display" class="mocks-display">
    <!-- Mock drafts will be displayed here -->
  </div>
</div>

<script>
// Mock data manually embedded for now - will be replaced with Jekyll data
const mockData = [
  {
    "id": "2026-mock-1",
    "title": "2026 Mock Draft #1",
    "year": 2026,
    "date": "Nov 02, 2025",
    "url": "/adrian-charania/mocks/2026-mock-1/",
    "picks": [
      {"overall": 1, "team": "Expiring Goods", "player": "Jeremiyah Love", "pos": "RB", "note": ""},
      {"overall": 2, "team": "Cock Bowers", "player": "Jordan Tyson", "pos": "WR", "note": ""},
      {"overall": 3, "team": "DOOS BOYS", "player": "Carnell Tate", "pos": "WR", "note": ""},
      {"overall": 4, "team": "Expiring Goods", "player": "Makai Lemon", "pos": "WR", "note": ""},
      {"overall": 5, "team": "Lil Peanuts Padres", "player": "Fernando Mendoza", "pos": "QB", "note": ""},
      {"overall": 6, "team": "Highland Hawgs", "player": "Jonah Coleman", "pos": "RB", "note": ""},
      {"overall": 7, "team": "DOOS BOYS", "player": "Denzel Boston", "pos": "WR", "note": ""},
      {"overall": 8, "team": "Winston's Warriors", "player": "Chris Bell", "pos": "WR", "note": ""},
      {"overall": 9, "team": "THE DUKES'", "player": "Ty Simpson", "pos": "QB", "note": ""},
      {"overall": 10, "team": "THE DUKES'", "player": "Kenyon Sqdiq", "pos": "TE", "note": ""},
      {"overall": 11, "team": "Arlington Lads", "player": "Justice Haynes", "pos": "RB", "note": ""},
      {"overall": 12, "team": "Cock Bowers", "player": "Dante Moore", "pos": "QB", "note": ""}
    ]
  }
];

(function() {
  // Position colors matching rankings page
  const positionColors = {
    'QB': { bg: '#e3f2fd', border: '#2196f3', text: '#1976d2' },
    'RB': { bg: '#ffebee', border: '#f44336', text: '#c62828' },
    'WR': { bg: '#e8f5e9', border: '#4caf50', text: '#2e7d32' },
    'TE': { bg: '#f3e5f5', border: '#9c27b0', text: '#7b1fa2' }
  };

  // League teams in draft order
  const teams = [
    "Expiring Goods",
    "Cock Bowers",
    "DOOS BOYS",
    "Expiring Goods",
    "Lil Peanuts Padres",
    "Highland Hawgs",
    "DOOS BOYS",
    "Winston's Warriors",
    "THE DUKES'",
    "THE DUKES'",
    "Arlington Lads",
    "Cock Bowers"
  ];

  // Filter and display mocks
  function filterMocks() {
    const yearFilter = document.getElementById('year-filter').value;
    const mockFilter = document.getElementById('mock-filter').value;
    const displayInfo = document.getElementById('display-info');
    
    let filtered = mockData;
    
    if (yearFilter !== 'all') {
      filtered = filtered.filter(m => m.year == yearFilter);
    }
    
    if (mockFilter !== 'all') {
      filtered = filtered.filter(m => m.id === mockFilter);
    }
    
    // Update display info
    const yearText = yearFilter === 'all' ? 'All Years' : yearFilter;
    const mockText = mockFilter === 'all' ? 'All Mocks' : (filtered[0]?.title || 'All Mocks');
    displayInfo.innerHTML = `Showing: <strong>${yearText}</strong> · <strong>${mockText}</strong>`;
    
    renderMocks(filtered);
  }

  // Render mock drafts
  function renderMocks(mocks) {
    const display = document.getElementById('mocks-display');
    
    if (mocks.length === 0) {
      display.innerHTML = '<p class="no-mocks">No mock drafts found for selected filters.</p>';
      return;
    }
    
    display.innerHTML = mocks.map(mock => {
      // Sort picks by overall
      const sortedPicks = [...mock.picks].sort((a, b) => a.overall - b.overall);
      
      // Build draft board rows
      const rows = teams.map((team, index) => {
        const pick = sortedPicks.find(p => p.overall === index + 1);
        const posColor = pick ? positionColors[pick.pos] : {};
        
        return `
          <div class="draft-row">
            <div class="draft-cell team-cell">
              <strong>${team}</strong>
            </div>
            <div class="draft-cell pick-cell" style="${pick ? `background: ${posColor.bg}; border-color: ${posColor.border};` : ''}">
              ${pick ? `
                <div class="pick-overall">#${pick.overall}</div>
                <div class="pick-player"><strong>${pick.player}</strong></div>
                <div class="pick-position" style="color: ${posColor.text}">${pick.pos}</div>
                ${pick.note ? `<div class="pick-note">${pick.note}</div>` : ''}
              ` : `
                <div class="pick-empty">No pick</div>
              `}
            </div>
          </div>
        `;
      }).join('');
      
      return `
        <div class="mock-card">
          <div class="mock-header">
            <h2><a href="${mock.url}">${mock.title}</a></h2>
            <div class="mock-meta">
              <span class="mock-year">${mock.year}</span>
              <span class="mock-date">${mock.date}</span>
            </div>
          </div>
          <div class="draft-board-container">
            <div class="draft-board-header">
              <div class="draft-header-cell team-col">Team</div>
              <div class="draft-header-cell pick-col">Pick</div>
            </div>
            <div class="draft-board">
              ${rows}
            </div>
          </div>
          <div class="mock-stats">
            <div class="stat-item">
              <span class="stat-label">Total Picks</span>
              <span class="stat-value">${sortedPicks.length}</span>
            </div>
            ${getPositionStats(sortedPicks)}
          </div>
        </div>
      `;
    }).join('');
  }

  // Get position statistics
  function getPositionStats(picks) {
    const stats = { QB: 0, RB: 0, WR: 0, TE: 0 };
    picks.forEach(pick => {
      if (stats.hasOwnProperty(pick.pos)) {
        stats[pick.pos]++;
      }
    });
    
    return Object.entries(stats).map(([pos, count]) => {
      const color = positionColors[pos];
      return `
        <div class="stat-item" style="color: ${color.text}">
          <span class="stat-label">${pos}</span>
          <span class="stat-value">${count}</span>
        </div>
      `;
    }).join('');
  }

  // Event listeners
  document.getElementById('year-filter').addEventListener('change', function() {
    // Update mock filter options based on year
    const year = this.value;
    const mockSelect = document.getElementById('mock-filter');
    const options = mockSelect.querySelectorAll('option[data-year]');
    
    options.forEach(opt => {
      if (year === 'all' || opt.dataset.year === year) {
        opt.style.display = '';
      } else {
        opt.style.display = 'none';
      }
    });
    
    filterMocks();
  });
  
  document.getElementById('mock-filter').addEventListener('change', filterMocks);

  // Initial render
  filterMocks();
})();
</script>

<style>
.mocks-container {
  max-width: 1400px;
  margin: 0 auto;
}

.mocks-header {
  margin-bottom: 2rem;
  padding-bottom: 1rem;
  border-bottom: 2px solid #0b0f1a;
}

.mocks-header h1 {
  margin: 0 0 1rem 0;
  font-size: 2rem;
  font-weight: 800;
}

.mocks-filters {
  display: flex;
  gap: 1rem;
  align-items: center;
  margin-bottom: 1rem;
  flex-wrap: wrap;
}

.mocks-filters label {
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

.mocks-info {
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

.mocks-info strong {
  color: #0b0f1a;
}

.mocks-display {
  display: flex;
  flex-direction: column;
  gap: 2rem;
}

.mock-card {
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  overflow: hidden;
}

.mock-header {
  background: #0b0f1a;
  color: white;
  padding: 1.5rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 1rem;
}

.mock-header h2 {
  margin: 0;
  font-size: 1.5rem;
}

.mock-header a {
  color: white;
  text-decoration: none;
}

.mock-header a:hover {
  color: #4caf50;
}

.mock-meta {
  display: flex;
  gap: 1rem;
  align-items: center;
}

.mock-year {
  background: #4caf50;
  padding: 0.25rem 0.75rem;
  border-radius: 20px;
  font-weight: 700;
  font-size: 0.9rem;
}

.mock-date {
  color: #c9d1d9;
  font-size: 0.9rem;
}

.draft-board-container {
  padding: 1.5rem;
}

.draft-board-header {
  display: flex;
  background: #0b0f1a;
  color: white;
  border-radius: 6px 6px 0 0;
}

.draft-header-cell {
  padding: 1rem;
  font-weight: 700;
  text-transform: uppercase;
  font-size: 0.85rem;
  letter-spacing: 0.5px;
}

.draft-header-cell.team-col {
  width: 200px;
  flex-shrink: 0;
  border-right: 1px solid #333;
}

.draft-header-cell.pick-col {
  flex: 1;
}

.draft-board {
  border: 2px solid #0b0f1a;
  border-top: none;
  border-radius: 0 0 6px 6px;
}

.draft-row {
  display: flex;
  border-bottom: 1px solid #e0e0e0;
  transition: background 0.2s;
}

.draft-row:last-child {
  border-bottom: none;
}

.draft-row:nth-child(even) {
  background: #fafafa;
}

.draft-row:hover {
  background: #f5f5f5;
}

.draft-cell {
  padding: 1rem;
  display: flex;
  flex-direction: column;
  justify-content: center;
  min-height: 90px;
}

.team-cell {
  width: 200px;
  flex-shrink: 0;
  background: #f5f5f5;
  border-right: 2px solid #0b0f1a;
  font-weight: 700;
  color: #0b0f1a;
}

.pick-cell {
  flex: 1;
  border: 2px solid #e0e0e0;
  border-radius: 4px;
  margin: 4px;
  padding: 0.75rem;
  transition: all 0.2s;
}

.pick-overall {
  font-size: 0.7rem;
  font-weight: 600;
  color: #999;
  margin-bottom: 0.25rem;
}

.pick-player {
  font-size: 1rem;
  font-weight: 700;
  color: #0b0f1a;
  margin-bottom: 0.25rem;
}

.pick-position {
  font-size: 0.85rem;
  font-weight: 600;
  margin-bottom: 0.25rem;
}

.pick-note {
  font-size: 0.75rem;
  color: #666;
  font-style: italic;
  margin-top: 0.25rem;
}

.pick-empty {
  font-size: 0.9rem;
  color: #ccc;
  font-style: italic;
  text-align: center;
}

.mock-stats {
  padding: 1rem 1.5rem;
  background: #f5f5f5;
  display: flex;
  gap: 1.5rem;
  flex-wrap: wrap;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.25rem;
}

.stat-label {
  font-size: 0.75rem;
  color: #666;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.stat-value {
  font-size: 1.5rem;
  font-weight: 800;
  color: #0b0f1a;
}

.no-mocks {
  padding: 3rem;
  text-align: center;
  color: #999;
  font-style: italic;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

@media (max-width: 768px) {
  .mocks-header h1 {
    font-size: 1.5rem;
  }
  
  .mocks-filters {
    flex-direction: column;
    align-items: stretch;
  }
  
  .filter-select {
    width: 100%;
  }
  
  .mocks-info {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .mock-header {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .team-cell {
    width: 150px;
  }
  
  .draft-header-cell.team-col {
    width: 150px;
  }
  
  .pick-cell {
    min-height: 70px;
    padding: 0.5rem;
  }
  
  .mock-stats {
    flex-direction: column;
    gap: 1rem;
  }
}
</style>

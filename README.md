# Adrian Charania Dynasty Hub

Jekyll site for dynasty fantasy football content: mock drafts, rookie rankings, trade news, tweets, blogs, and DynaZTy stats.

## Setup

```bash
bundle install
bundle exec jekyll serve
```

Visit `http://localhost:4000/adrian-charania`

## Deploy to GitHub Pages

1. Create a new repository on GitHub (e.g., `adrian-charania` or `adrian-charania.github.io`)

2. Add the remote and push:
```bash
git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPO-NAME.git
git branch -M main
git push -u origin main
```

3. Enable GitHub Pages:
   - Go to your repository Settings → Pages
   - Under "Source", select "Deploy from a branch"
   - Choose `main` branch and `/ (root)` folder
   - Click Save

4. Update `_config.yml`:
   - If using `username.github.io` repo: Remove `baseurl` line
   - If using `adrian-charania` repo: Update `url` to `https://YOUR-USERNAME.github.io`

5. Your site will be available at:
   - `https://YOUR-USERNAME.github.io/adrian-charania/` (if using subdirectory)
   - `https://YOUR-USERNAME.github.io/` (if using root repo)

## Collections

- **News**: `/news/` - Trade alerts and news posts
- **Blog**: `/blog/` - Blog posts
- **Rankings**: `/rankings/` - Interactive rookie rankings
- **Mocks**: `/mocks/` - Mock draft boards
- **Trades**: `/trades/` - Trade analysis
- **Tweets**: `/tweets/` - Tweet embeds
- **Stats**: `/stats/` - DynaZTy league stats

## Helper Scripts

- `bin/new_news.sh slug` - Create new news post
- `bin/new_mock.sh slug` - Create new mock draft
- `bin/new_ranking.sh slug` - Create new rankings


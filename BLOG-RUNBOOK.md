# Blog Operations Runbook

How to manage https://securityfirstai.org — written to be actionable without context.

## What this site is

- **Platform:** GitHub Pages, "Deploy from a branch" (main, root), Jekyll build.
- **Domain:** securityfirstai.org, DNS at Cloudflare.
  - Apex: 4 A records → 185.199.108/109/110/111.153
  - `www`: CNAME → shortleashai.github.io
  - GitHub verification TXT: `_github-pages-challenge-shortleashai` (keep it)
  - Proxy off (grey cloud) on all GitHub records; HTTPS served by GitHub, Enforce HTTPS on.
- **Certificate:** Let's Encrypt via GitHub, renews automatically, expires 2027-03-20.
- **Account:** GitHub username `shortleashai` (display name SecurityFirstAI). Renamed twice; old usernames `GlyndenOpSec`, `SecurtyFirstAI`.
- **HTTPS:** enforced. `http://` 301s to `https://`.

**Repo:** `shortleashai/securityfirstai.org` (renamed from lumo-permissions-samples; old URLs redirect). Local checkout folder may still be called lumo-permissions-samples.

## Structure

```
_config.yml          site title/desc/url; permalink: /posts/:slug/; exclude list (README, BLOG-RUNBOOK, scripts not published)
_layouts/default.html  shell: head/SEO, header (Blog/Archive/Podcasts/News/Projects/Now/About/Contact/GitHub), footer, favicon, rss link, Cloudflare analytics beacon
_layouts/page.html     generic page: eyebrow, h1, lede, then body
_layouts/post.html     post page: h1, byline (author + reading time), post-footer links, giscus comments
index.html             home: hero + auto-list of site.posts with per-post thumbnails
archive.md             /archive/ — year-grouped timeline, oldest first, topic filter
_posts/                YYYY-MM-DD-slug.md = one post, published at /posts/slug/
about.md               /about/
contact.md             /contact/ — Web3Forms form (access key in the page, by design)
news.md                /news/ — news sources from _data/news.yml + headline from _data/news_latest.yml
podcasts.md            /podcasts/ — podcasts from _data/podcasts.yml + episode from _data/latest.yml
projects.md            /projects/
now.md                 /now/
404.html               custom not-found
_data/news.yml         news source list (name, url, image, description, feed)
_data/podcasts.yml     podcast list (same fields)
scripts/               update_news.py, update_podcasts.py — run daily by workflows, write the generated _data files
.github/workflows/     news.yml, podcasts.yml — daily 06:23 / 06:17 UTC + manual dispatch
assets/css/style.css   all styling; CSS vars, light+dark via prefers-color-scheme
assets/fonts/          self-hosted Newsreader + IBM Plex Mono woff2
assets/img/favicon.svg, lumo-permissions-thumbnail.jpg
samples/<topic>/   downloadable files that belong to a post
CNAME                  securityfirstai.org
.gitignore             _site, caches, vendor, OS/editor noise
```

## Publishing a post

1. Create `_posts/YYYY-MM-DD-my-slug.md`.
2. Front matter:

```
---
layout: post
title: "Post Title"
date: YYYY-MM-DD
description: "One-sentence summary for search/social cards."
image: /assets/img/lumo-permissions-thumbnail.jpg
author: Short Leash
---
```

3. Body in Markdown. Push. Live at https://securityfirstai.org/posts/my-slug/ in ~1 min.
   Home page and RSS pick it up automatically. Do not edit index.html for new posts.

## Editing anything else

Edit the file, commit, push. The Build/Deployments tab shows progress; the
`github-pages` environment holds one deployment per push (a log, not a quota).

## Live features and where they are configured

- Analytics: live. Cloudflare Web Analytics beacon (token 850c62fa... in
  _layouts/default.html, before </body>). Installed via the "Enable with JS
  Snippet installation" RUM setting because the zone is grey-cloud — automatic
  injection cannot work. Dashboard: Analytics & Logs -> Web Analytics.
- Code highlighting works out of the box via Rouge (Jekyll default) with ``` fenced blocks.
- Comments are live on post pages via giscus (GitHub Discussions, "General"
  category, repo-id R_kgDOWaUX_A, category-id DIC_kwDOWaUX_M4DN8An, mapped by
  pathname, theme follows preferred_color_scheme). Config lives in
  _layouts/post.html. If the repo is renamed, update data-repo there and
  reinstall/verify the giscus GitHub app on the new name.
- News and podcasts: the /news/ and /podcasts/ pages read _data/news.yml and
  _data/podcasts.yml for the source list, and the generated _data/news_latest.yml
  and _data/latest.yml for the headline/episode line. Both generated files are
  rewritten daily by the two workflows; edit the source lists, never the
  generated files. Add a source by copying a block in the source .yml and
  committing — the push triggers the workflow.
- Contact form: Web3Forms (access key is a hidden field in contact.md; the key
  is harmless to publish, it only routes submissions to the inbox). Topic chips
  set the hidden `subject` field. A honeypot checkbox named `botcheck` is in place.
- The old URL /linkedin-post-lumo-permissions-security.html redirects via
  jekyll-redirect-from. If that plugin is dropped, keep a manual redirect page.
- If renaming the GitHub account again: update remote URL, links in _posts and
  about.md, the TXT challenge record name, and repo-local git user.email.

## To-do

- Patreon: live at patreon.com/SecurityFirstAI. Linked from the Support section
  on /about/ and from the footer in _layouts/default.html; the Sponsor button on
  the repo comes from .github/FUNDING.yml (patreon: SecurityFirstAI). It is pure
  gratuity: no tiers and no gated content, so keep the About copy free of
  "early access" or member-benefit wording.
- GitHub Sponsors: live at github.com/sponsors/shortleashai, also in FUNDING.yml
  (github: shortleashai) and linked from the About page and footer. The repo
  Sponsorships feature flag (hasSponsorshipsEnabled) is ON: without it the
  Sponsor button does not render even with a correct FUNDING.yml. Set via the
  GraphQL updateRepository mutation; the UI checkbox is Settings > General >
  Features > Sponsorships.
- Buy Me a Coffee: live at buymeacoffee.com/securityfirstai. Third support
  channel, in FUNDING.yml (buy_me_a_coffee: securityfirstai), the About page
  and the footer.
- Sample permissions files carry `//` comments (JSONC). They are not valid
  strict JSON, so `python3 -m json.tool` fails on them. Decide whether to note
  that in the post or ship a comment-free copy alongside. Left as-is on purpose.

## Known quirks

- Post images live in assets/img (thumbnail jpg), referenced as /assets/img/lumo-...jpg in post front matter (image:).
- Samples live under samples/<topic>/, linked from the post body by full GitHub URL.
- The repo README now describes the site; the sample files are in samples/.
- The checkout folder may still be named lumo-permissions-samples locally — git doesn't care.

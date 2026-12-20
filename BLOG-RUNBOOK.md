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
_config.yml          site title/desc/url; permalink: /posts/:slug/
_layouts/default.html  shell: header (Posts/Archive/About/GitHub), footer, favicon, og:image, rss link
_layouts/post.html     post page: h1, byline (author + reading time), post-footer links, giscus comments
index.html             home: hero + auto-list of site.posts with per-post thumbnails
archive.md             /archive/ — year-grouped timeline, oldest first, auto
_posts/                YYYY-MM-DD-slug.md = one post, published at /posts/slug/
about.md               /about/
404.html               custom not-found
assets/css/style.css   all styling; CSS vars, light+dark via prefers-color-scheme
assets/img/favicon.svg, lumo-permissions-thumbnail.jpg
samples/<topic>/   downloadable files that belong to a post
CNAME                  securityfirstai.org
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
image: /lumo-permissions-thumbnail.jpg
author: Short Leash
---
```

3. Body in Markdown. Push. Live at https://securityfirstai.org/posts/my-slug/ in ~1 min.
   Home page and RSS pick it up automatically. Do not edit index.html for new posts.

## Editing anything else

Edit the file, commit, push. The Build/Deployments tab shows progress; the
`github-pages` environment holds one deployment per push (a log, not a quota).

## Pending / next ideas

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
- The old URL /linkedin-post-lumo-permissions-security.html redirects via
  jekyll-redirect-from. If that plugin is dropped, keep a manual redirect page.
- If renaming the GitHub account again: update remote URL, links in _posts and
  about.md, the TXT challenge record name, and repo-local git user.email.

## Known quirks

- Post images live in assets/img (thumbnail jpg), referenced as /assets/img/lumo-...jpg in post front matter (image:).
- Samples live under samples/<topic>/, linked from the post body by full GitHub URL.
- The repo README now describes the site; the sample files are in samples/.
- The checkout folder may still be named lumo-permissions-samples locally — git doesn't care.

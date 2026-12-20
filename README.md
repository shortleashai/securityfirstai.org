# Security First AI — securityfirstai.org

Source of the blog at <https://securityfirstai.org>: notes on AI agent
security, permissions, and the tools I break on purpose.

Built with plain Jekyll and served by GitHub Pages from `main`. No theme, no
build step, no dependencies beyond what GitHub Pages provides.

## What lives here

```
_config.yml            site title, description, URL, permalinks
_layouts/
  default.html         page shell: head/SEO, header nav, footer, analytics beacon
  post.html            post page: title, byline, reading time, post footer, comments
_posts/                one Markdown file per post: YYYY-MM-DD-slug.md
index.html             home page: hero + auto-generated post list
archive.md             /archive/ — year-grouped timeline of all posts
about.md               /about/
404.html               custom not-found page
assets/css/style.css   all styling (CSS variables, light + dark)
assets/img/            favicon and post images
samples/<post-slug>/   downloadable files that belong to a post
CNAME                  custom domain
BLOG-RUNBOOK.md        operations runbook (DNS, publishing, quirks)
```

## Publishing a post

1. Create `_posts/YYYY-MM-DD-my-slug.md` with front matter:

   ```yaml
   ---
   layout: post
   title: "Post Title"
   date: YYYY-MM-DD
   description: "One-sentence summary for search and social cards."
   image: /assets/img/some-thumbnail.jpg
   author: Short Leash
   ---
   ```

2. Write the body in Markdown. Fenced code blocks are syntax-highlighted
   automatically (Rouge).
3. If the post ships files, put them under `samples/<post-slug>/` and link to
   them.
4. Commit and push to `main`. The site rebuilds in about a minute; the home
   page, archive, and RSS pick the post up automatically.

`description` sets the meta description and share-card text — if omitted, the
first paragraph is used instead, which is rarely what you want.

## Samples

- `samples/lumo-code-permissions/` — Linux and Windows `permissions.json`
  starting points for Lumo Code.
- `samples/claude-code-permissions/` — equivalent Claude Code settings files
  (untested; treat as a starting point).

## Local preview

```sh
bundle exec jekyll serve   # or: jekyll serve
```

## Licence

No warranty. Test any configuration against your own setup before trusting
it — that is the whole point of the exercise.

---
layout: default
title: My Favorite Cybersecurity and AI Podcasts
permalink: /podcasts/
---

<div class="podcast-page">
  <h1>My Favorite Cybersecurity and AI Podcasts</h1>
  <p class="archive-intro">Shows I actually listen to, in no particular order. Each card links to the podcast home page; the line below is its most recent episode.</p>

{% for p in site.data.podcasts %}
  {% assign ep = site.data.latest[p.name] %}
  <article class="podcast-row">
    <a class="podcast-art" href="{{ p.url }}" aria-hidden="true" tabindex="-1">
      <img src="{{ p.image }}" alt="{{ p.name }} cover art" width="96" height="96" loading="lazy">
    </a>
    <div class="podcast-body">
      <h2><a href="{{ p.url }}">{{ p.name }}</a></h2>
      <p class="podcast-desc">{{ p.description }}</p>
      {% if ep %}
      <p class="podcast-latest">
        Latest: <a href="{{ ep.url }}">{{ ep.title }}</a>
        <span class="podcast-date">&middot; {{ ep.date | date: "%b %-d, %Y" }}</span>
      </p>
      {% endif %}
    </div>
  </article>
{% endfor %}

  <p class="podcast-footnote">Most recent episodes are refreshed daily from each show's RSS feed.</p>
</div>

---
layout: default
title: My Favorite Cybersecurity and AI Podcasts
permalink: /podcasts/
---

<div class="podcast-page">
  <header class="podcast-header">
    <p class="eyebrow">Listening list</p>
    <h1>My Favorite Cybersecurity and AI Podcasts</h1>
    <p class="podcast-intro">Shows I actually listen to, in no particular order. Each card links to the podcast home page; the line below is its most recent episode.</p>
  </header>

  <section class="podcast-list">
{% for p in site.data.podcasts %}
  {% assign ep = site.data.latest[p.name] %}
    <article class="podcast-card">
      <a class="podcast-art" href="{{ p.url }}" target="_blank" rel="noopener noreferrer" aria-hidden="true" tabindex="-1">
        <img src="{{ p.image }}" alt="{{ p.name }} cover art" width="104" height="104" loading="lazy">
      </a>
      <div class="podcast-body">
        <h2><a href="{{ p.url }}" target="_blank" rel="noopener noreferrer">{{ p.name }}<span class="ext" aria-hidden="true">&#8599;</span></a></h2>
        <p class="podcast-desc">{{ p.description }}</p>
        {% if ep %}
        <p class="podcast-latest">
          <span class="podcast-label">Latest episode</span>
          <a href="{{ ep.url }}" target="_blank" rel="noopener noreferrer">{{ ep.title }}</a>
          <span class="podcast-date">{{ ep.date | date: "%b %-d, %Y" }}</span>
        </p>
        {% endif %}
      </div>
    </article>
{% endfor %}
  </section>

  <p class="podcast-footnote">Most recent episodes are refreshed daily from each show's RSS feed.</p>
</div>

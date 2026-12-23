---
layout: default
title: My Favorite Cybersecurity and AI News Sources
permalink: /news/
---

<header class="page-head">
  <p class="eyebrow">Reading list</p>
  <h1>My Favorite Cybersecurity and AI News Sources</h1>
  <p class="lede">Where I get my daily security and AI news, in no particular order. Each card links to the publication; the line below is today's headline.</p>
</header>

<div class="podcast-list">
{% for s in site.data.news %}
  {% assign item = site.data.news_latest[s.name] %}
  <article class="podcast-card">
    <a class="podcast-art" href="{{ s.url }}" target="_blank" rel="noopener noreferrer" aria-hidden="true" tabindex="-1">
      <img src="{{ s.image }}" alt="{{ s.name }} logo" width="104" height="104" loading="lazy">
    </a>
    <div class="podcast-body">
      <h2><a href="{{ s.url }}" target="_blank" rel="noopener noreferrer">{{ s.name }}<span class="ext" aria-hidden="true">&#8599;</span></a></h2>
      <p class="podcast-desc">{{ s.description }}</p>
      {% if item %}
      <p class="podcast-latest">
        <span class="podcast-label">Headline</span>
        <a href="{{ item.url }}" target="_blank" rel="noopener noreferrer">{{ item.title }}</a>
        <span class="podcast-date">{{ item.date | date: "%b %-d, %Y" }}</span>
      </p>
      {% endif %}
    </div>
  </article>
{% endfor %}
</div>

<p class="podcast-footnote">Headlines are refreshed daily from each publication's RSS feed.</p>

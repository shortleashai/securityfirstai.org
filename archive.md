---
layout: default
title: Archive
permalink: /archive/
---

<h1>Archive</h1>
<p class="archive-intro">Everything published here, oldest first.</p>

{% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" | sort: "name" %}
{% for year in posts_by_year reversed %}
  <h2 class="archive-year">{{ year.name }}</h2>
  <ul class="archive-list">
    {% for post in year.items %}
      <li>
        <span class="archive-date">{{ post.date | date: "%b %-d" }}</span>
        <a href="{{ post.url | relative_url }}">{{ post.title }}</a>
        {% if post.image %}<img class="archive-thumb" src="{{ post.image }}" alt="" width="22" height="22">{% endif %}
      </li>
    {% endfor %}
  </ul>
{% endfor %}

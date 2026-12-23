---
layout: default
title: Archive
permalink: /archive/
---

<header class="page-head">
  <p class="eyebrow">Archive</p>
  <h1>Everything published here</h1>
  <p class="lede">Oldest first. Pick a topic to narrow it down.</p>
</header>

{% assign all_tags = "" | split: "" %}
{% for post in site.posts %}{% for tag in post.tags %}{% assign t = tag | slugify %}{% unless all_tags contains t %}{% assign all_tags = all_tags | push: t %}{% endunless %}{% endfor %}{% endfor %}

<div class="topic-filter" id="topic-filter">
  <a href="{{ '/archive/' | relative_url }}" data-topic="">All</a>
  {% for tag in all_tags %}
    <a href="{{ '/archive/' | relative_url }}?topic={{ tag }}" data-topic="{{ tag }}">{{ tag | replace: '-', ' ' | capitalize }}</a>
  {% endfor %}
</div>

{% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" | sort: "name" %}
{% for year in posts_by_year reversed %}
  <h2 class="archive-year">{{ year.name }}</h2>
  <ul class="archive-list">
    {% for post in year.items %}
      <li data-tags="{% for tag in post.tags %}{{ tag | slugify }} {% endfor %}">
        <span class="archive-date">{{ post.date | date: "%b %-d" }}</span>
        <a href="{{ post.url | relative_url }}">{{ post.title }}</a>
        {% if post.image %}<img class="archive-thumb" src="{{ post.image }}" alt="" width="22" height="22">{% endif %}
      </li>
    {% endfor %}
  </ul>
{% endfor %}

<script>
(function () {
  var params = new URLSearchParams(window.location.search);
  var topic = params.get('topic');
  if (!topic) return;
  document.querySelectorAll('#topic-filter a').forEach(function (a) {
    a.classList.toggle('active', a.dataset.topic === topic);
  });
  document.querySelectorAll('.archive-list li').forEach(function (li) {
    li.style.display = li.dataset.tags.indexOf(topic) === -1 ? 'none' : '';
  });
})();
</script>

---
permalink: /
title: "About"
hide_title: true
author_profile: true
redirect_from:
  - /about/
  - /about.html
---

<div class="bio" markdown="1">

I study Indonesian politics and write reports for clients. Much of what I know comes from conversations with my network of sources and from looking at statistical data.

My other hat is academic. I teach at a graduate school in Jakarta and occasionally conduct academic research. I received my PhD in Political Science from Northwestern University.

If you'd like to connect, I'm on <a class="inline-pill" href="https://www.linkedin.com/in/gde-dwitya-141127286/" target="_blank" rel="noopener"><i class="fab fa-linkedin" aria-hidden="true"></i> LinkedIn</a>.

</div>

<div class="recent-posts">
<p class="recent-posts__label"><a class="tag" href="{{ '/commentary/' | relative_url }}">#commentary</a></p>
{% assign home_posts = site.posts | where_exp: "p", "p.published_in" %}{% for post in home_posts limit:3 %}{% assign outlet = post.published_in | split: "*" %}
<p class="recent-posts__item"><a href="{{ post.url | relative_url }}">{{ post.title }}</a>{% if outlet.size > 1 %} <span class="recent-posts__date"><em>{{ outlet[1] }}</em>, {{ post.date | date: "%Y" }}</span>{% endif %}</p>
{% endfor %}
</div>

<div class="recent-posts">
<p class="recent-posts__label"><a class="tag" href="{{ '/analysis/' | relative_url }}">#analysis</a></p>
{% assign home_analysis = site.posts | where_exp: "p", "p.published_in == nil" %}{% for post in home_analysis limit:3 %}
<p class="recent-posts__item"><a href="{{ post.url | relative_url }}">{{ post.title }}</a> <span class="recent-posts__date">{{ post.date | date: "%B %Y" }}</span></p>
{% endfor %}
</div>

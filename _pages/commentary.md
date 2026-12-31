---
permalink: /commentary/
title: "Commentary"
hide_title: true
author_profile: false
redirect_from:
  - /writings/
  - /writing/
  - /commentaries/
  - /op-eds/
  - /blog/fakultas-sastra-setelah-revolusi/
  - /blog/rimbaud-muda/
  - /blog/kinoki-si-mata-kamera/
  - /blog/pada-suatu-ketika-jakarta-beat/
  - /blog/frampton-dan-les-paul-hitam/
---

{% comment %} The list builds itself: any post with a published_in line in its header appears here, in full text. {% endcomment %}
{% assign pieces = site.posts | where_exp: "p", "p.published_in" %}
<div class="commentary-list">
{% for post in pieces %}
{% assign outlet = post.published_in | split: "*" %}{% assign dek = post.excerpt | strip_html | split: ". " | first | strip %}
<article class="archive__item commentary-item">
  <h2 class="archive__item-title" style="margin-top: 0;"><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>
  <p class="commentary-item__meta">{% if outlet.size > 1 %}<em>{{ outlet[1] }}</em> · {% elsif post.published_in contains "CRCS UGM" %}<em>CRCS UGM Newsletter</em> · {% endif %}{% include post-date.html date=post.date precision=post.date_precision %}{% if post.lang == "id" or post.content contains 'lang="id"' %} · in Indonesian{% endif %}</p>
  <p class="commentary-item__dek">{{ dek }}</p>
</article>
{% endfor %}
</div>

## Elsewhere

- "New Order's Authoritarian Legacies and Indonesia's Democratic Decline: A Reassessment" (with Iqra Anugrah). *Review of Democracy*, CEU Democracy Institute, March 3, 2026. [[link]](https://revdem.ceu.edu/2026/03/03/indonesias-democratic-decline/){:target="_blank" rel="noopener"}
- "Lessons from the Mayor and the Imam." *The Jakarta Globe*, December 10, 2010.
- "A Hand for Tifatul." *The Jakarta Globe*, November 15, 2010.
- "Jumping in with Two Feet." *The Jakarta Globe*, November 1, 2010.

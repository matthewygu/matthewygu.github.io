---
layout: default
title: About
# The links under the bio. Icons come from the link (see _includes/link-icon.html).
links:
  - label: gu.ma@northeastern.edu
    url: mailto:gu.ma@northeastern.edu
  - label: linkedin.com/in/iammg
    url: https://www.linkedin.com/in/iammg/
  - label: github.com/matthewygu
    url: https://github.com/matthewygu
  - label: Relevant Coursework
    url: /coursework.html
    icon: book
---

{% include style.html %}
<style>
  .nav-links .nav-link[href$="index.html"] {
    opacity: 1 !important;
    font-weight: 600 !important;
  }
  /* Contact list: one line each, icon then the real address */
  .about-list { list-style: none; margin: 1.75rem 0 0 !important; padding: 0 !important; }
  .page .about-list li { margin: 0.5rem 0 0; }
  .page .about-list a {
    display: inline-flex;
    align-items: center;
    gap: 0.6rem;
    color: var(--body-color) !important;
    text-decoration: none !important;
  }
  .page .about-list .link-icon {
    width: 16px;
    height: 16px;
    flex: none;
    color: var(--back-link);
    transition: color 0.2s;
  }
  .page .about-list a span {
    text-decoration: underline;
    text-decoration-color: rgba(128, 128, 128, 0.4);
    text-decoration-thickness: 1px;
    text-underline-offset: 3px;
    transition: text-decoration-color 0.2s;
  }
  .page .about-list a:focus-visible { outline: 2px solid var(--back-link); outline-offset: 3px; border-radius: 2px; }
  @media (hover: hover) {
    .page .about-list a:hover span { text-decoration-color: currentColor; }
    .page .about-list a:hover .link-icon { color: var(--body-color); }
  }
  /* Short page: the intro sits a little above the middle of the space
     between the header and the footer (top and bottom space in a 2:3 ratio),
     where a block looks centered. Once the page grows, the spacers shrink
     to nothing and it reads top-down as usual. */
  .main { display: flex; flex-direction: column; }
  .main::before { content: ""; flex: 2 1 0; }
  .main::after { content: ""; flex: 3 1 0; }
  .main > .page { width: 100%; }
</style>

<div class="page" markdown="1">

# Hi, I'm Matthew

Hi! I'm a CS + IE student at Northeastern fascinated by robotics and autonomous systems, particularly drones and autonomous cars. My goal is to be effective at creating change by acquiring technical depth to build from first principles and operational judgment to make real systems work at scale - the latter is why I chose to study IE. Nice to meet you!

<ul class="about-list">{% for l in page.links %}<li><a href="{{ l.url }}"{% if l.url contains "://" %} target="_blank" rel="noopener"{% endif %}>{% include link-icon.html link=l %}<span>{{ l.label }}</span></a></li>{% endfor %}</ul>

</div>

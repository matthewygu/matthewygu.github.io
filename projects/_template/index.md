---
# ================================================================
#  NEW PROJECT PAGE
# ================================================================
#  1. Copy this whole folder and rename the copy, e.g. projects/drone-landing/
#     (folders starting with _ like this one are never published).
#  2. Add a card in _data/work.yml:
#        - title: "Drone Landing"
#          summary: "One line about it."
#          link: /projects/drone-landing/
#          image: hero.jpg          # optional, a file in this folder
#     The page's heading and summary come from that card.
#  3. Write below. Keep images and videos in this same folder.
#  4. Preview: run these in Terminal, then open http://localhost:4000
#     (the page reloads as you save; Ctrl+C stops the server).
#        cd ~/Downloads/05_Personal_Projects/"Portfolio Website"/matthewygu.github.io
#        export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH"
#        bundle exec jekyll serve --livereload
#
#  The example page (localhost:4000/projects/example/) shows all of it rendered.
# ================================================================
layout: project
title: Drone Landing        # the browser-tab title
---

{% comment %} ------------- CHEAT SHEET (delete when done) -------------

PAGE ORDER: demo, then Overview, Results, Design decisions, Appendix.
  A skimmer should know it worked before reaching any engineering.
  Every sentence shows a decision, a skill in use, or evidence; cut the rest.

FORMATTING: **bold** only the key result numbers, *italic* for captions,
  `code` for literal names (files, functions, parameters), $x$ for symbols.

MATH (like LaTeX)
  Inline:   $e^{i\pi} + 1 = 0$
  Display:  put $$ on its own line, the equation, then $$ again:
              $$
              \dot{x} = Ax + Bu
              $$
  A real dollar sign: \$   ("$5 or $10" is fine as is)

IMAGE (paste or drag into this file: VS Code copies it here)
  ![What it shows](photo.jpg)
  *Optional caption: an italic line right under the image.*

IMAGE SIZE (default is the full column width; any image scales up or down)
  ![Icon](icon.png){: width="200"}          200 pixels wide, height follows
  ![Icon](icon.png){: width="50%"}          half the column
  ![Icon](icon.png){: height="120"}         120 pixels tall, width follows
  ![Icon](icon.png){: width="300" height="80"}   exact box (can stretch it)
  ![Icon](icon.png){: width="200" .pixel}   tiny pixel art: stays crisp, not blurry

MEDIA IS SHRUNK AUTOMATICALLY WHEN YOU COMMIT: photos resized, videos made
  720p MP4, iPhone HEIC/MOV/HDR converted, location data removed, and the
  links in this file updated. To do it by hand first:  ./shrink projects/<this-folder>

VIDEO (drag an .mp4 or .mov in; ./shrink makes it web-sized)
  <video src="demo.mp4" controls></video>
  *Optional caption.*
  For a silent looping clip, like a GIF:
  <video src="demo.mp4" autoplay muted loop playsinline></video>

SIDE BY SIDE (images or short clips)
  {% include row.html images="a.jpg, b.jpg" caption="Optional caption." %}

YOUTUBE (for longer videos; unlisted works)
  {% include youtube.html link="https://youtu.be/..." caption="Optional caption." %}

APPENDIX (a collapsed row at the very end; the words after "appendix" are a
  gray hint of what's inside). Normal Markdown goes inside:
  {% appendix Full model · Code · Report %}
  ![Full model](model-full.png)
  - [Code on GitHub](https://github.com/...)
  - [Report (PDF)](report.pdf)
  {% endappendix %}

------------------------------------------------------------ {% endcomment %}

{% comment %} DEMO (no heading): 5-10 s of it working, before any text.
  Put demo.mp4 in this folder and move this line below the comment:
  <video src="demo.mp4" autoplay muted loop playsinline></video>
{% endcomment %}

## Overview
{% comment %} The problem, what you built (one line), the headline result.
  Then one context line: where · when · solo or team (and your part) · tools. {% endcomment %}

[The problem.] [What I built.] [The headline result, with a number.]

[Course or employer] · [Term] · [Solo, or team of N: my part] · [Tools]

## Results
{% comment %} 2-3 bullets, one **bold number** each, against a baseline or target.
  Then evidence: a montage of several trials and one failure with its cause. {% endcomment %}

- [Result with a **number**]

## Design decisions
{% comment %} One ### per hard problem, named after the problem, not the stage.
  Each: why it was hard, what you chose, why over the obvious alternative.
  Include one debugging story (symptom, cause, fix, what it changed).
  Plots that need explaining go here, next to the choice they support. {% endcomment %}

### [Hard problem 1]

### Limits and next steps

{% appendix Full model · Code · Report %}
- [Code on GitHub](https://github.com/...)
{% endappendix %}

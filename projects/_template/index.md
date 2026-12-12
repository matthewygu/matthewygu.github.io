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
#  4. Preview at cd ~/Downloads/05_Personal_Projects/"Portfolio Website"/matthewygu.github.io export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH" bundle exec jekyll serve --livereload
# http://localhost:4000 (the page reloads as you save).
#
#  The example page (localhost:4000/projects/example/) shows all of it rendered.
# ================================================================
layout: project
title: Drone Landing        # the browser-tab title
---

## Overview

Plain Markdown: **bold**, *italic*, [link](https://example.com), `code`.

{% comment %} ------------- CHEAT SHEET (delete when done) -------------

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

------------------------------------------------------------ {% endcomment %}

## What I built

## Results

## What I learned

---
# ================================================================
#  NEW PROJECT PAGE
# ================================================================
#  1. Copy this whole folder and rename the copy, e.g. projects/drone-landing/
#     (folders starting with _ like this one are never published).
#  2. Add a card in _data/work.yml (for a paper page, a Research entry):
#        - title: "Drone Landing"
#          summary: "One line about it."
#          link: /projects/drone-landing/
#          image: hero.jpg          # optional, a file in this folder
#     The page's heading and summary come from that card.
#  3. Write below. Keep images and videos in this same folder.
#  4. Preview: run these in Terminal, then open http://localhost:4000
#     (the page reloads as you save; Ctrl+C stops the server).
#        cd path/to/matthewygu.github.io      # your local copy of this repo
#        export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH"
#        bundle exec jekyll serve --livereload
#
#  The exemplar (localhost:4000/projects/example/) shows all of it rendered;
#  for a paper you led, see localhost:4000/projects/example-paper/.
# ================================================================
layout: project
title: Drone Landing        # the browser-tab title
# Under the title, like a paper's venue: where and when (course, lab, or event)
venue: Northeastern University, CS 5330, Fall 2026
# Only for a project with collaborators (you first, as first author). Names
# can link to people's pages:
# authors: "Matthew Gu, [Jane Doe](https://janedoe.com)"
# links:                    # optional links under the title
#   - label: Report
#     url: report.pdf        # a file in this folder, or any URL
#   - label: Code
#     url: https://github.com/...
#   Each link gets an icon from its URL (GitHub, PDF, YouTube...). To pick
#   one yourself, add  icon: github | paper | video | slides | data | link | none
---

{% comment %} ------------- CHEAT SHEET (delete when done) -------------

THE PAGE, READER FIRST: a teaser, then Overview, Results, Approach,
  Conclusion. Most readers (recruiters, busy professors) decide within a
  minute whether you can do the work, and few care about the details, so
  the proof comes first and the how comes after, for those who want it.
  Small projects can merge sections; always keep Overview and Results.
  Need background before the results make sense (a niche problem)? Add a
  short ## Background after Overview. Most projects don't.

BEFORE YOU WRITE (the structure is decided before the sentences)
  1. The message: one sentence on what you did and why it's impressive, and
     two or three claims, each backed by a specific result. Think like the
     reader: what would make them say "this person can do the work"?
     Everything on the page serves these.
  2. The teaser: the one picture or clip that shows the whole idea. Someone
     who sees only that should understand the project.
  3. The evidence: list every figure and table, each with the question it
     answers.
  4. The outline: one sentence per planned paragraph, under each heading.
     If the outline alone tells the story, the page will too.

FIVE RULES
  1. Every claim points to evidence: a number, a figure, or a demo.
  2. Every number says what it's compared against, how it's measured, and
     under what conditions.
  3. Every design choice names the alternative you didn't take, and why.
  4. Explain why, not just what: after each result, a sentence on what
     causes it.
  5. Show a failure; don't just mention one. Falling short of a strong
     baseline is fine when you explain where and why.

AFTER A DRAFT: reread it in passes: structure (does each section do its
  job?), then clarity (read it aloud), then precision (the same term for the
  same thing, every number checked). Then have someone read it cold: where
  they get confused is the most useful feedback you'll get.

FORMATTING: **bold** only the key result numbers, *italic* for captions,
  `code` for literal names (files, functions, parameters), $x$ for symbols.

MATH (like LaTeX)
  Inline:   $e^{i\pi} + 1 = 0$
  Display:  put $$ on its own line, the equation, then $$ again:
              $$
              \dot{x} = Ax + Bu
              $$
  A real dollar sign: \$   ("$5 or $10" is fine as is)

IMAGE (put the file in this folder)
  ![What it shows](photo.jpg)
  *Optional caption: an italic line right under the image. Write it to stand
  on its own: someone skimming only the pictures should get the point.*

PDF FIGURES (straight from a paper): write them like any image
  ![A plot](plot.pdf)
  ![A plot](plot.pdf#page=2)        another page of the PDF
  ![Plots](plots.pdf#pages)         every page, as slides (see SLIDES)
  ![Plots](plots.pdf#pages=2-4)     just some pages
  They become pictures when the site is built. Needs poppler on your Mac
  once:  brew install poppler

IMAGE SIZE (default is the full column width; any image scales up or down)
  ![Icon](icon.png){: width="200"}          200 pixels wide, height follows
  ![Icon](icon.png){: width="50%"}          half the column
  ![Icon](icon.png){: height="120"}         120 pixels tall, width follows
  ![Icon](icon.png){: width="300" height="80"}   exact box (can stretch it)
  ![Icon](icon.png){: width="200" .pixel}   tiny pixel art: stays crisp, not blurry

MEDIA IS SHRUNK FOR YOU: when you commit, photos and videos are made
  web-sized (photos at most 2400 px, video 720p MP4), location and camera
  data are removed, and iPhone HEIC/MOV files become JPG/MP4, with links in
  this file updated. To do it by hand first:  ./shrink projects/<this-folder>
  (add -n to preview). PDFs are left alone: they become pictures when the
  site is built (see PDF FIGURES). Files over 50 MB stop the commit.

TABLE (columns split by |; colons in the second row align them: :--- left,
  ---: right, for numbers). An italic line after a blank line is its caption.
  | Method      | Error (%) |
  |:------------|----------:|
  | Baseline    | 13.15     |
  | Mine        | **7.08**  |
  {: width="60%"}       (optional, right under the table: its width, centered;
                         a number means pixels, e.g. {: width="420"})

  *What the table shows. Lower is better.*

VIDEO (an .mp4 file in this folder): written like an image, and works like
  one (caption, width, side by side, slides):
  ![What it shows](demo.mp4)
  *Optional caption.*
  It plays by itself, silently and on a loop, while it's on screen, like a
  GIF, and pauses when scrolled away. Settings go on the style line:
  ![Demo](demo.mp4)
  {: width="60%" speed="2"}
    autoplay="no"    waits for a click, with controls and sound (narration)
    controls="yes"   show the play bar anyway
    loop="no"        play once
    muted="no"       with sound (only with autoplay="no": browsers don't
                     allow sound to start on its own)
    speed="2"        twice as fast (0.5: half speed)
    start="3" end="8"  play only that stretch, in seconds
    poster="frame.jpg" the picture shown before it plays

SIDE BY SIDE: put the images on one line. They keep the same layout on
  every screen (smaller on a phone; tap one to enlarge it) and line up at
  the same height. The caption goes underneath, as for one image:
  ![Before](before.jpg) ![After](after.jpg)
  *Before and after.*

  Two image lines with no blank line between them count as one line, so
  leave a blank line between images that should be separate figures.

STYLE LINE: a line right under the images changes how they show:
  ![One](a.jpg) ![Two](b.jpg) ![Three](c.jpg)
  {: .slides}
  *Optional caption.*
    {: .slides}   SLIDES: one at a time, with left/right arrows (or swipe)
    {: .stack}    side by side on a computer, stacked on a phone (for
                  pictures too detailed to shrink)
    {: width="60%"}   the whole group at that width, centered (phones:
                  full width). Combine: {: .stack width="60%"}
  No spaces around = in a style line: {: width = "60%"} is silently ignored.

SHORT CLIPS SIDE BY SIDE: on one line, like images (settings on the style
  line apply to each):
  ![Before](a.mp4) ![After](b.mp4)
  *Optional caption.*

YOUTUBE (for longer videos; unlisted works)
  {% include youtube.html link="https://youtu.be/..." caption="Optional caption." %}

LINK TO A COURSE: /coursework.html# plus the subject and number, lowercase,
  no space. It opens on that course, expanded and highlighted:
  [ME 3460 Robot Dynamics and Control](/coursework.html#me3460)
  (on your local preview, each open course has a Copy link button)

LINKS (buttons under the title: code, report, video): set links: in the
  front matter at the top of this file. Link to the GitHub repo for code
  rather than pasting it here.

A PAPER YOU LED (first author, major contribution): the same page, plus
  authors: in the front matter (you first), the venue, Paper/Code/Video
  buttons, and a citation at the end. Every code block gets a Copy button:
  ## Citation
  ```bibtex
  @inproceedings{gu2027name, title = {...}, author = {Gu, Matthew and ...}, ...}
  ```
  The citation's colors: citation_colors: mono (default), earth, sky, melon
  or apple, set in _config.yml for the whole site, or in this page's front
  matter.
  In _data/work.yml, give it a Research entry whose link: is this page (no
  card: its heading comes from that entry, and previous/next go between
  research pages). See projects/example-paper/.

APPENDIX (optional: a collapsed row at the very end, for deep-dive material
  like the full model, extra plots, or derivations; the words after
  "appendix" are a gray hint of what's inside). Normal Markdown goes inside:
  {% appendix Full model · Extra results %}
  ![Full model](model-full.png)
  *Click the image to see it full size.*
  {% endappendix %}

------------------------------------------------------------ {% endcomment %}

{% comment %} TEASER (no heading): one picture or 5-10 s of video that shows it
  working, before any text. Put the file in this folder and move a line like
  this below the comment:
  ![What it shows](demo.mp4)
{% endcomment %}

## Overview

{% comment %} What is it, and why should anyone care? 3-5 sentences: the
  problem in plain words (what it is, why it's hard, where existing
  solutions fall short), what you built in one sentence, the headline result
  with a number and what it's compared against, and your role and any
  recognition. No jargon: a recruiter should follow every word. Someone who
  stops reading here should know what you did and how well it worked. {% endcomment %}

## Results

{% comment %} Did it work, and how well? Mostly pictures. First one plain line
  of setup: the data or test conditions, the baseline (a prior method, a
  requirement, or your previous version), and what the numbers measure.
  Then one ### per question the reader would ask (e.g. "Does it fix the
  problem? What does it cost?"): a figure or small table, the key numbers in
  **bold**, and a sentence on why. Show the problem and the fix side by
  side, before and after, rather than in separate places. End with one case
  where it fails. {% endcomment %}

## Approach

{% comment %} How does it work, and why should it work? For readers who want
  the how. Start with one overview figure and a short paragraph walking
  through it, explaining background terms where they first come up. Then
  the intuition: why this should beat the baseline or the obvious solution.
  Then each key design choice, one ### each, named after the choice: what
  you chose, the alternative you didn't, and why (with evidence where you
  have it). {% endcomment %}

## Conclusion

{% comment %} What does it show, and where does it stop? What the work shows,
  in a sentence or two, without repeating the Overview. Then where it stops
  working and why (show a failure if you can), and what it would take to go
  further. A short paragraph that closes the page. {% endcomment %}

{% comment %} Optional: deep-dive material in an appendix (see the cheat sheet). {% endcomment %}

---
layout: project
title: Example project          # the browser-tab title
# venue: where and when, under the title: course, lab, or event
venue: Northeastern University, CS 5330, Fall 2026
# authors: only with collaborators. You first; names can link to pages.
authors: "Matthew Gu, [A. Teammate](https://example.com)"
# links: buttons under the title. url is a file in this folder or any URL.
# The icon comes from the link (see "Buttons under the title" below);
# icon: picks one yourself.
links:
  - label: Report
    url: sample-pages.pdf
  - label: Code
    url: https://github.com/matthewygu
  - label: Video
    url: "#videos"
  - label: Slides
    url: sample-pages.pdf
    icon: slides
# Optional, normally taken from this page's card in _data/work.yml:
# summary: "A different line under the title than on the card"
# short_title: "Short name"   # large on phones, and in previous/next
# image: /projects/example/sample-wide.jpg   # the link-preview picture (path from the site's top folder)
---

<!-- THE PROJECT EXEMPLAR. Every feature of a project page, each with the
     Markdown that makes it, in the standard order. Copy from here; start
     new pages from projects/_template/. Local only: it shows at
     localhost:4000/projects/example/ and is never published. -->

![The project working](sample-clip.mp4)
*The teaser goes first, before any text and with no heading: one picture, or 5–10 seconds of video, that shows the whole project working.*

## Overview

**What this section is for:** in 3–5 plain sentences, the problem and why it's hard, what you built, the headline result with a number and what it's compared against, and your role. Someone who reads only this should know what you did and how well it worked. Every page uses the same sections in the same order: teaser, Overview, Results, Approach, Conclusion, then an optional appendix.

Below, each feature shows the Markdown to write, then what it looks like. On a wide screen, the dots on the left are a table of contents, built from the `##` headings (it appears once a page has three or more).

### Text and math

Write **bold** for key numbers only, *italic* for emphasis, [links](https://github.com/matthewygu), and `code` for literal names like files and parameters. Math works as in LaTeX: $e_t = x_t - x^\ast$ inline. Prices like $5 or $10 are left alone; write `\$` for a dollar sign that sits next to math.

```markdown
**bold**, *italic*, [a link](https://...), `code`, and math: $e_t = x_t - x^\ast$
```

### Linking to a course

Every course on the Coursework page has its own address: `/coursework.html#` followed by the subject and number in lowercase with no space, like `#me3460` for ME 3460. A link to it scrolls to that course, opens its description, and briefly highlights it. Use it anywhere you'd write a course name; the text in brackets is what readers see. On your local preview, each open course description has a **Copy link** button that copies the address for you. Outside the site, such as on LinkedIn, use the full address: `https://matthewygu.github.io/coursework.html#me3460`.

```markdown
A bonus project for [ME 3460 Robot Dynamics and Control](/coursework.html#me3460).
```

A bonus project for [ME 3460 Robot Dynamics and Control](/coursework.html#me3460).

### Buttons under the title

Set `links:` at the top of the file (see the front matter of this page). Each button gets an icon from its link: GitHub links get the GitHub icon; PDFs and arXiv get a paper; YouTube and Vimeo a video; and otherwise the label decides (a label with "slides", "video", "data", "paper", "report" or "code" in it). To choose, add `icon:` with one of github, paper, video, slides, data, link or none.

### The card on the Work page

The card lives in `_data/work.yml`, under `projects:`. Its `title` and `summary` are also this page's heading and the line under it, so you write them once. Optional fields: `image` (a file in this folder, or a short .mp4 that loops), `image_position` (which part to keep when it's cropped to 16:9: top, bottom, left, right or center), `label` (a quiet line at the bottom, like "Course project · ME 3460"), and `short_title` (for previous/next and phones). Previous and next follow the order of the cards.

```yaml
  - title: "Example project"
    summary: "One line about it."
    link: /projects/example/
    image: hero.jpg
```

## Background

**Optional; most projects skip it.** Add a short `## Background` after the Overview only when readers need context before the results make sense, such as a niche problem.

## Results

**What this section is for:** did it work, and how well? Mostly pictures. Start with one plain line of setup: the test conditions, the baseline (a prior method, a requirement, or your previous version), and what the numbers measure. Then one `###` per question a reader would ask, each answered by a figure or table, the key numbers in bold, and a sentence on why. Every number says what it's compared against. End with one case where it fails.

### One image with a caption

Put the image file in this page's folder. An italic line right under an image is its caption: write it so it stands on its own for someone who only looks at the pictures. Captions can have math: $\theta \in [0, 2\pi)$.

```markdown
![What it shows](photo.jpg)
*The caption.*
```

![A wide sample image](sample-wide.jpg)
*A caption.*

### Image size

The default is the full column. Add a size right after the image: pixels or a percentage of the column for the width, or a height; the other side follows. Both together make an exact box. `.pixel` keeps tiny pixel art crisp.

```markdown
![Icon](icon.png){: width="200"}
![Icon](icon.png){: width="50%"}
![Icon](icon.png){: height="120"}
![Icon](icon.png){: width="300" height="80"}
![Icon](icon.png){: width="64" .pixel}
```

![A sample at 200 pixels](sample-a.jpg){: width="200"}
*`{: width="200"}`*

![Pixel art](sample-b.jpg){: width="64" .pixel}
*`{: width="64" .pixel}`*

### Side by side

Images on one line sit side by side at the same height, on phones too; short videos can share the line. One caption goes under the group. Two image lines with no blank line between them count as one line, so leave a blank line between separate figures.

```markdown
![Before](before.jpg) ![After](after.jpg)
*Before (left) and after (right).*
```

![First sample](sample-a.jpg) ![Second sample](sample-b.jpg)
*Two images on one line.*

![Wide sample](sample-wide.jpg) ![Square sample](sample-a.jpg)
*Different shapes still line up at the same height.*

### Style lines: slides, stacking and width

A style line right under a group of images changes how it shows. `{: .slides}` shows one image at a time with arrows (click the figure and use the arrow keys, or swipe). `{: .stack}` keeps detailed pictures side by side on a computer and stacks them on a phone. `{: width="60%"}` sets the whole group's width, centered. Combine them in one line. Write no spaces around `=`: `{: width = "60%"}` is silently ignored.

```markdown
![One](a.jpg) ![Two](b.jpg) ![Three](c.jpg)
{: .slides}
*Caption.*

![Plot](plot.jpg) ![Map](map.jpg)
{: .stack width="60%"}
```

![First sample](sample-a.jpg) ![Second sample](sample-b.jpg) ![Wide sample](sample-wide.jpg)
{: .slides}
*`{: .slides}`: one at a time.*

![Wide sample](sample-wide.jpg) ![Square sample](sample-b.jpg)
{: .stack width="60%"}
*`{: .stack width="60%"}`: side by side here, stacked on a phone.*

### Tables

Columns are split by `|`. Colons in the second row align a column: `:---` left, `---:` right (use right for numbers). An italic line after a blank line is the caption. A size line right under the table makes it narrower and centered; phones still show it full width.

```markdown
| Method   | Error (%) |
|:---------|----------:|
| Baseline | 13.15     |
| Mine     | **7.08**  |
{: width="55%"}

*What the table shows. Lower is better.*
```

| Method   | Error (%) |
|:---------|----------:|
| Baseline | 13.15     |
| Mine     | **7.08**  |

*A full-width table.*

| Method   | Error (%) |
|:---------|----------:|
| Baseline | 13.15     |
| Mine     | **7.08**  |
{: width="55%"}

*The same table with `{: width="55%"}`.*

### Videos

Put an .mp4 in this folder and write it exactly like an image: it takes a caption, a size, a place on a line beside other images or clips, and slides. It plays by itself, silently and on a loop while it's on screen, like a GIF, and pauses when scrolled away. Settings go on the style line under it, or right after one video in a row to set just that one. The clips below count the seconds, so you can see each setting work.

```markdown
![What it shows](demo.mp4)
*Caption.*

![Before](a.mp4) ![After](b.mp4)
*Two clips side by side.*
```

![First run](sample-clip.mp4) ![Second run](sample-clip.mp4)
*Two clips on one line, like images.*

**Speed.** `speed="2"` plays twice as fast; `0.5`, half as fast:

![Normal speed](sample-timer.mp4) ![Twice as fast](sample-timer.mp4){: speed="2"}
*Left: normal. Right: `speed="2"`, the same clip at twice the speed.*

```markdown
![Normal speed](timer.mp4) ![Twice as fast](timer.mp4){: speed="2"}
*Caption.*
```

**A stretch of a clip.** `start` and `end`, in seconds, play only that part, looping within it, without editing the file:

![Seconds two to four](sample-timer.mp4)
{: start="2" end="4" width="60%"}
*`start="2" end="4"`: only seconds 2 to 4, over and over.*

```markdown
![Seconds two to four](timer.mp4)
{: start="2" end="4" width="60%"}
*Caption.*
```

**Once.** `loop="no"` plays it through and stops on the last frame:

![Played once](sample-timer.mp4)
{: loop="no" width="60%"}
*`loop="no"`: plays to 6 s, then stops.*

```markdown
![Played once](timer.mp4)
{: loop="no" width="60%"}
*Caption.*
```

**Click to play, with sound.** `autoplay="no"` waits for the reader and shows the play bar; sound is on (browsers never let sound start on its own, so videos that play by themselves are always silent). For narration or a talk:

![A soft beep each second](sample-sound.mp4)
{: autoplay="no" width="60%"}
*`autoplay="no"`: press play to hear it. Add `muted="no"` only to say so explicitly; it's the default here.*

```markdown
![What it shows](talk.mp4)
{: autoplay="no"}
*Caption.*
```

**A poster.** `poster` is the picture shown before it plays, handy with `autoplay="no"`:

![The clip, behind a poster](sample-timer.mp4)
{: autoplay="no" poster="sample-poster.jpg" width="60%"}
*`poster="sample-poster.jpg"`: shown until someone presses play.*

```markdown
![What it shows](demo.mp4)
{: autoplay="no" poster="frame.jpg"}
*Caption.*
```

**A play bar on a looping clip.** `controls="yes"` keeps the GIF-like playing but lets the reader pause, scrub, or go full screen:

![Looping, with a play bar](sample-timer.mp4)
{: controls="yes" width="60%"}
*`controls="yes"`: still plays by itself, with the play bar showing.*

```markdown
![What it shows](demo.mp4)
{: controls="yes"}
*Caption.*
```

**Slides.** Videos and pictures can share a set of slides; the arrows move between them:

![The timer](sample-timer.mp4) ![The flight](sample-clip.mp4) ![A still](sample-wide.jpg)
{: .slides}
*`{: .slides}` with two videos and a picture.*

```markdown
![The timer](timer.mp4) ![The flight](flight.mp4) ![A still](still.jpg)
{: .slides}
*Caption.*
```

Settings combine on one line, like `{: width="50%" speed="2" start="1" end="3"}`. With reduced motion turned on in the reader's settings, nothing plays by itself; every video shows a play bar instead.

### Show a failure

Don't just mention a failure; show it, with a picture and a sentence on why it happens. Falling short of a strong baseline is fine when you explain where and why.

## Approach

**What this section is for:** how it works, and why it should work, for readers who want the details. Start with one overview figure and a short walk through it. Then the intuition: why this should beat the baseline. Then one `###` per key design choice: what you chose, the alternative you didn't, and why.

### PDF figures

A PDF straight from a report or paper works like any image; it becomes a picture when the site is built, with blank margins trimmed. `#page=2` picks a page, `#pages` shows every page as slides, and `#pages=2-3` some of them. Previewing them on your Mac needs poppler once: `brew install poppler`.

```markdown
![A plot](plot.pdf)
![A plot](plot.pdf#page=2)
![Plots](plots.pdf#pages)
![Plots](plots.pdf#pages=2-3)
```

![A sample plot](sample-pages.pdf)
*`plot.pdf`: the first page.*

![A sample plot, page 2](sample-pages.pdf#page=2)
*`#page=2`*

![Sample plots](sample-pages.pdf#pages=2-3)
*`#pages=2-3`: as slides.*

### Display math

Put `$$` on its own line, the equation, then `$$` again.

```markdown
$$
\dot{x} = Ax + Bu
$$
```

$$
\min_{u_{0:T-1}} \; \sum_{t=0}^{T-1} \left( x_t^\top Q\, x_t + u_t^\top R\, u_t \right)
\quad \text{s.t.} \quad x_{t+1} = A x_t + B u_t
$$

### Lists, quotes and code

Start lines with `-` for a list or `1.` for a numbered one; math works inside. Start a line with `>` for a block quote. Code blocks go between lines of three backticks with the language name; they get highlighting and a Copy button, and dollar signs in them are left alone. For long code, link the repository from a Code button instead of pasting it.

- A list item with math: $Q \succeq 0$
- Another item

> A block quote, for the one takeaway.

```python
def lqr_cost(x, u, Q, R):
    return x @ Q @ x + u @ R @ u
```

### Pictures and videos are shrunk for you

When you commit, photos are resized to at most 2400 px, videos become 720p MP4, iPhone HEIC and MOV files are converted (with links in the page updated), and location data is removed. To do it by hand first, run `./shrink projects/<folder>` (add `-n` to preview). Files over 50 MB stop the commit. Click any image on a page to see it full size.

## Conclusion

**What this section is for:** what the work shows, in a sentence or two, without repeating the Overview; where it stops working and why; and what it would take to go further. A short paragraph that closes the page.

### YouTube

For longer videos, upload to YouTube (unlisted works) and paste the normal link.

```liquid
{% raw %}{% include youtube.html link="https://youtu.be/..." caption="Caption." %}{% endraw %}
```

{% include youtube.html link="https://youtu.be/VIDEO_ID" caption="A placeholder link, so it shows as unavailable." %}

{% appendix How to write an appendix %}
The appendix is an optional collapsed row at the very end, for deep-dive material: the full model, extra plots, derivations. The words after `appendix` are a gray hint of what's inside. Write normal Markdown inside: images, captions, math and links all work.

```liquid
{% raw %}{% appendix Full model · Extra results %}
![Full model](model-full.png)
*Click the image to see it full size.*
{% endappendix %}{% endraw %}
```

![A wide sample](sample-wide.jpg)
*An image inside the appendix.*
{% endappendix %}

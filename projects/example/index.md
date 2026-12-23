---
layout: project
title: Example project        # the browser-tab title
venue: Northeastern University, CS 5330, Fall 2026
authors: "Matthew Gu, [A. Teammate](https://example.com)"
links:
  - label: Report
    url: sample-pages.pdf          # a file in this folder
  - label: Code
    url: https://github.com/matthewygu
  - label: Video
    url: "#results"
  - label: Slides
    url: sample-pages.pdf
    icon: slides                   # pick the icon yourself
---

<!-- THE PROJECT EXEMPLAR: one page with every feature a project page has,
     laid out the standard way (teaser, Overview, Results, Approach,
     Conclusion, appendix). Each feature is followed by the Markdown that
     makes it. Everything here is made up. Its title, summary, label and
     picture come from its card under local_projects in _data/work.yml.
     Listed under local_only in _config.yml: localhost:4000/projects/example/
     only, never on the live site. The cheat sheet is projects/_template/. -->

<video src="sample-clip.mp4" autoplay muted loop playsinline></video>
*The teaser: one picture or 5–10 s of video, before any text, that shows the whole idea.*

```markdown
<video src="demo.mp4" autoplay muted loop playsinline></video>
*Caption.*
```

## Overview

A quadrotor that lands on a cart moving at up to 1.5 m/s, using only its downward camera. Existing landing controllers assume a still pad and miss a moving one by tens of centimeters. I built a tracker that predicts where the cart will be at touchdown, and the drone lands within **4 cm** of center, against **31 cm** for the standard still-pad controller. Team of two; I built the estimator and ran every flight test.

The Overview is 3–5 plain sentences: the problem, what you built, the headline number against a baseline, and your role. Text can be **bold**, *italic*, a [link](https://github.com/matthewygu) or `inline code`; math works like LaTeX, $e_t = x_t - x^\ast$; and dollar amounts like $5 stay plain.

## Results

One plain line of setup first: 20 landings per method, cart speeds 0–1.5 m/s, error measured by motion capture.

### Does it land on target?

![A landing from above](sample-wide.jpg)
*A caption stands on its own, and it can have math: error $\lVert p - p_\text{cart} \rVert$ at touchdown.*

```markdown
![A landing from above](landing.jpg)
*A caption: an italic line right under the image.*
```

| Method              | Landing error (cm) |
|:--------------------|-------------------:|
| Still-pad controller | 31.0              |
| Predictive (ours)   | **4.2**            |

*An italic line after a blank line is a table's caption. Lower is better.*

```markdown
| Method              | Landing error (cm) |
|:--------------------|-------------------:|
| Still-pad controller | 31.0              |
| Predictive (ours)   | **4.2**            |

*Caption.*
```

| Speed (m/s) | Error (cm) |
|:------------|-----------:|
| 0.5         | 2.9        |
| 1.5         | 5.8        |
{: width="55%"}

*A small table can be narrower: a size line right under it (phones show it full width).*

```markdown
| Speed (m/s) | Error (cm) |
|:------------|-----------:|
| 0.5         | 2.9        |
{: width="55%"}
```

### Before and after

Images on one line sit side by side, at the same height, on phones too.

![Without prediction](sample-a.jpg) ![With prediction](sample-b.jpg)
*Without prediction (left) and with it (right).*

```markdown
![Without](before.jpg) ![With](after.jpg)
*Caption.*
```

A wide image and a square one still line up:

![Wide](sample-wide.jpg) ![Square](sample-a.jpg)
*Different shapes, same height.*

### Every run, one at a time

A style line right under the images changes how they show. `{: .slides}` shows one at a time with arrows (click the figure and use the arrow keys, or swipe).

![Run 1](sample-a.jpg) ![Run 2](sample-b.jpg) ![Run 3](sample-wide.jpg)
{: .slides}
*One at a time.*

```markdown
![Run 1](run1.jpg) ![Run 2](run2.jpg) ![Run 3](run3.jpg)
{: .slides}
*Caption.*
```

`{: .stack}` keeps detailed pictures side by side on a computer and stacks them on a phone; `width="60%"` sets the whole group's width. Combine them:

![Wide](sample-wide.jpg) ![Square](sample-b.jpg)
{: .stack width="60%"}
*Side by side here at 60% width, stacked on a phone.*

```markdown
![Wide](plot.jpg) ![Square](map.jpg)
{: .stack width="60%"}
```

Short clips side by side (videos can't go on an image line):

{% include row.html images="sample-clip.mp4, sample-clip.mp4" caption="Two clips in a row play silently on loop, like a GIF." %}

```liquid
{% raw %}{% include row.html images="a.mp4, b.mp4" caption="Caption." %}{% endraw %}
```

### Where it fails

Always show one failure. Above 1.5 m/s the cart leaves the camera's view before touchdown:

<video class="manual" src="sample-clip.mp4" controls></video>
*A video with `class="manual"` waits for a click instead of playing on its own (for narration).*

```markdown
<video class="manual" src="talk.mp4" controls></video>
```

## Approach

Start with one overview figure and a short walk through it. PDFs straight from a report work like images:

![The pipeline](sample-pages.pdf)
*A PDF shows its first page.*

```markdown
![The pipeline](pipeline.pdf)            first page
![The pipeline](pipeline.pdf#page=2)     any page
![Stages](stages.pdf#pages)              every page, as slides
![Stages](stages.pdf#pages=2-3)          just some pages
```

![Page 2](sample-pages.pdf#page=2)
*`#page=2`: any page you choose.*

![All stages](sample-pages.pdf#pages=2-3)
*`#pages=2-3`: some pages, as slides.*

### Predict, don't chase

Then one ### per design choice: what you chose, the alternative, and why. Chasing the cart's current position lags by the controller's delay; predicting where it will be at touchdown removes the lag. The cart follows

$$
x_{t+1} = A x_t + w_t, \qquad w_t \sim \mathcal{N}(0, Q)
$$

- Lists work, with math inside: $Q \succeq 0$
- Numbered lists start lines with `1.`

```python
# Code blocks get highlighting and a Copy button; $signs$ here are left alone.
def predict(x, A, steps):
    for _ in range(steps):
        x = A @ x
    return x
```

### Image sizes

Any image can be resized; the default is the full column.

![A detail](sample-a.jpg){: width="200"}
*`{: width="200"}`: 200 pixels wide. Also `width="50%"`, `height="120"`, or both for an exact box.*

![A tiny icon](sample-b.jpg){: width="64" .pixel}
*`{: width="64" .pixel}`: tiny pixel art stays crisp.*

## Conclusion

> A block quote, for the one takeaway.

What the work shows in a sentence or two, where it stops and why, and what it would take to go further. A longer video can go on YouTube:

{% include youtube.html link="https://youtu.be/VIDEO_ID" caption="A YouTube embed (this link is a placeholder, so it shows as unavailable)." %}

```liquid
{% raw %}{% include youtube.html link="https://youtu.be/..." caption="Caption." %}{% endraw %}
```

{% appendix Full model · Extra results %}
The appendix is a collapsed row at the very end, for curious readers: the full model, extra plots, derivations. The words after `appendix` are the gray hint.

![The full model, too detailed to read at column width](sample-wide.jpg)
*Click any image to see it full size.*

```liquid
{% raw %}{% appendix Full model · Extra results %}
![Full model](model.png)
{% endappendix %}{% endraw %}
```
{% endappendix %}

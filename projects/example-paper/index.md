---
layout: project
title: "GraspPrior: Learning Dexterous Grasps from Human Video"   # the browser-tab title
venue: Example Conference 2027 · Oral
authors: 'Matthew Gu\*, [A. Author](https://example.com)\*, [B. Advisor](https://example.com) <br><small>\* equal contribution</small>'
links:
  - label: Paper
    url: https://arxiv.org/abs/0000.00000
  - label: Code
    url: https://github.com/matthewygu
  - label: Video
    url: https://youtu.be/example
  - label: Slides
    url: sample-pages.pdf
  - label: Data
    url: https://example.com
    icon: data
# citation_colors: sky   # this page only; the site-wide setting is in _config.yml
---

<!-- THE RESEARCH EXEMPLAR: how a paper you led looks as its own page, the
     standard way. Make one only when you're the first author with a major
     contribution; for other papers, a Research entry in _data/work.yml that
     links to the lab's page or the paper is enough. The heading, short title
     and link-preview text come from its Research entry in _data/work.yml,
     and previous/next go between research pages only. Every Markdown
     feature from projects/example/ works here too. Everything is made up.
     Local only (listed under local_only in _config.yml). -->

![The robot hand imitating a human grasp](sample-wide.jpg)
*The teaser: every grasp the robot tries starts from one it saw a person make.*

## Overview

Robot hands are hard to teach: every new object needs new demonstrations. GraspPrior learns where and how to grasp from ordinary videos of people handling objects, then turns that into a starting point the robot refines on its own. On 40 household objects it never saw in training, it succeeds **2.1×** as often as a grasp planner without the human prior.

The header works like a paper's: authors with you first (names can link to people's pages, `\*` marks equal contribution), the venue with any honor, and buttons for the paper, code, video, slides and data. On a phone the short title shows large, with the full title beneath.

## Results

All results are on 40 objects held out from training, 10 attempts each, on the real robot.

### Does the prior help?

| Method | Success (%) |
|:---|---:|
| Grasp planner | 31.0 |
| Planner + human prior (ours) | **65.5** |

*Grasp success over 400 real attempts. Higher is better.*

![Without the prior](sample-a.jpg) ![With the prior](sample-b.jpg)
*Grasps without the prior (left) and with it (right).*

### Where does it fail?

It still fails on thin, flat objects that people slide off tables before picking up, a motion the prior never sees.

## Approach

![The method](sample-pages.pdf#pages)
*The method, one stage per page.*

The prior comes from video alone: no robot data is needed until the final refinement step, which is why a few minutes of practice per object is enough.

## Conclusion

GraspPrior shows that ordinary human video carries enough about grasping to give a robot a strong head start. Handling objects that must be slid or flipped first would need video of those motions too.

## Citation

```bibtex
@inproceedings{gu2027graspprior,
  title     = {GraspPrior: Learning Dexterous Grasps from Human Video},
  author    = {Gu, Matthew and Author, A. and Advisor, B.},
  booktitle = {Example Conference},
  year      = {2027}
}
```

{% appendix More results · Hyperparameters %}
![A wide sample](sample-wide.jpg)
*Extra results go here.*

| Parameter | Value |
|:---|---:|
| Learning rate | 3e-4 |
| Batch size | 64 |
{% endappendix %}

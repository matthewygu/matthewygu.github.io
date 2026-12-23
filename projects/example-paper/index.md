---
layout: project
title: "GraspPrior: Learning Dexterous Grasps from Human Video"   # the browser-tab title
# venue: the conference or journal and year, plus any honor
venue: Example Conference 2027 · Oral
# authors: in the paper's order. Names can link to people's pages; \* marks
# equal contribution (explain it after a <br>, as here).
authors: 'Matthew Gu\*, [A. Author](https://example.com)\*, [B. Advisor](https://example.com) <br><small>\* equal contribution</small>'
# links: Paper, Code, Video, Slides, Data. Icons come from the link, as on
# project pages; icon: picks one yourself.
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
# citation_colors: sky   # this page's citation colors: mono, earth, sky, melon or apple (site-wide: _config.yml)
---

<!-- THE RESEARCH EXEMPLAR. A paper page, in the standard order, with
     instructions for every paper-only feature. Every feature from the
     project exemplar (projects/example/) works here too. Local only: it
     shows at localhost:4000/projects/example-paper/ and is never published. -->

![The robot hand imitating a human grasp](sample-wide.jpg)
*The teaser: the paper's key figure or a short clip, before any text and with no heading.*

## Overview

**When a paper gets its own page:** only when you're the first author with a major contribution. For any other paper, the Research entry on the Work page is enough; point its `link:` at the lab's page or the paper.

**What this section is for:** the abstract in plain words, in 3–5 sentences: the problem, the idea, the headline result with a number and its baseline, and what it means. A recruiter should follow every word.

### The header

The title comes from this paper's Research entry in `_data/work.yml` (below), and on a phone its `short_title` shows large with the full title beneath. The author line, venue and buttons come from the front matter at the top of this file: list authors in the paper's order, link names to people's pages, and mark equal contribution with `\*` plus a note. Put an honor like Oral after the venue.

### The Research entry on the Work page

Each paper is one entry under `research:` in `_data/work.yml`. There is no project card: previous and next on paper pages go between papers only, in the order of the entries. Fields:

- `title` and `link` (this page, `/projects/<folder>/`, or the lab's page or the paper)
- `authors`: put `**two asterisks**` around your name to bold it, and `\*` after names with equal contribution
- `venue` (or "Under review"), and `note` for an honor, shown in bold
- `role`: one line on your part, which readers most want on a paper with many authors
- `summary`: one line about the paper, also the text of the link preview
- `short_title`, for previous/next and phones
- `image`: the teaser figure, as a path from the site's top folder, or a short .mp4 loop; `image_position` picks the part kept when it's cropped to 16:9
- `links`: label and URL pairs, with icons as on the buttons above

```yaml
  - title: "GraspPrior: Learning Dexterous Grasps from Human Video"
    short_title: "GraspPrior"
    link: /projects/graspprior/
    authors: '**Matthew Gu**\*, A. Author\*, B. Advisor'
    venue: "Example Conference 2027"
    note: "Oral"
    role: "Built the method and ran every robot experiment."
    summary: "Robot hands learn to grasp from ordinary videos of people."
    image: projects/graspprior/teaser.jpg
    links:
      - label: Paper
        url: https://arxiv.org/abs/...
```

Before listing a paper that isn't public yet, check with your PI; until it's on arXiv, list it with no links, or leave it off.

## Results

**What this section is for:** the paper's main results, mostly figures and tables: one plain line of setup (data, baseline, metric), then one `###` per claim, the key numbers in bold, and one case where it fails.

| Method | Success (%) |
|:---|---:|
| Grasp planner | 31.0 |
| Planner + human prior (ours) | **65.5** |

*A results table, with its caption.*

![Without the prior](sample-a.jpg) ![With the prior](sample-b.jpg)
*A before-and-after figure.*

## Approach

**What this section is for:** the method, starting from one overview figure, then the key design choices: what you chose, the alternative, and why. Figures can come straight from the paper's PDF.

![The method](sample-pages.pdf#pages)
*The paper's method figure, one page per slide (`![Method](method.pdf#pages)`).*

## Conclusion

**What this section is for:** what the paper shows, in a sentence or two; its limits; and what comes next.

## Citation

**How to add the citation:** a `## Citation` section at the end with the BibTeX in a code block marked `bibtex`. It gets a Copy button. Its colors are set by `citation_colors:` in `_config.yml`, or on one page in its front matter.

```bibtex
@inproceedings{gu2027graspprior,
  title     = {GraspPrior: Learning Dexterous Grasps from Human Video},
  author    = {Gu, Matthew and Author, A. and Advisor, B.},
  booktitle = {Example Conference},
  year      = {2027}
}
```

{% appendix More results · Hyperparameters %}
The appendix works as on project pages: extra results, hyperparameters, proofs.

| Parameter | Value |
|:---|---:|
| Learning rate | 3e-4 |
| Batch size | 64 |
{% endappendix %}

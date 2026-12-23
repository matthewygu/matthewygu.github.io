# matthewygu.github.io
Personal website.

## Editing

| To change…                         | Edit                                   |
|------------------------------------|----------------------------------------|
| Work page (project cards, research)| `_data/work.yml`                       |
| A project's write-up               | `projects/<name>/index.md`             |
| Add a new project page             | copy the folder `projects/_template/`  |
| About page                         | `index.md`                             |
| Add / change a course              | `_data/courses.yml`                    |
| Coursework settings (current term, sections, order) | `_data/coursework.yml` |

Push to `main` and GitHub Pages rebuilds the site.

## Writing a project page

Each project is a folder in `projects/` holding `index.md` and its images and
videos. Write in Markdown; math works as in LaTeX (`$x$`, `$$ … $$`); an
italic line under an image is its caption. The cheat sheet is in
`projects/_template/index.md`. `projects/example/` shows every feature
rendered, and `projects/example-paper/` shows a paper page (both on your local
preview only; they are never published).

Photos and videos are shrunk automatically when you commit (resized, iPhone
HEIC/MOV/HDR converted, location data removed, links updated), by the commit
check in `.githooks/pre-commit`. To shrink by hand and see the result first:

    ./shrink projects/<name>        # add -n to preview without changing anything

The commit check also stops any file over 50 MB. It's on for this copy of the
repo; on a new computer, turn it on once with:

    git config core.hooksPath .githooks

## Coursework

To link to one course from any page, add `#` plus its subject and number,
lowercase with no space: `[ME 3460](/coursework.html#me3460)`. The page opens
on that course, expanded and highlighted. On your local preview, each open
course has a "Copy link" button that copies its address.

Running locally (`bundle exec jekyll serve`) the Coursework page also shows
planned courses under a "Local preview" banner; the live site never does.

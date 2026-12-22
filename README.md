# Ian's Website

## Updating the academic pages

Edit the source files in the project root. Quarto writes the public site to `docs/`, so edits to that directory are overwritten on render.

| To update | Edit |
| --- | --- |
| Papers, authors, status and both research questions | `_data/papers.lua` |
| Upcoming talks, past talks and poster venues | `_data/talks.lua` |
| TA courses and guest lectures | `_data/courses.lua` |
| Research interests and upcoming talk invitation | `index.qmd` |
| Publications section heading | `publications.qmd` |
| Poster title and download | `presentations.qmd` |
| Instructor of Record | `teaching.qmd` |
| Shared navigation, CV, introduction, profile links, award and footer | `_academic.html` |
| Collaborator URLs and record formatting | `_academic.lua` |
| Layout, colors and typography | `academic.css` |

Copy an existing entry, keep the commas between entries, and put it in display order. Use a unique paper id. Talks that reference it inherit the paper title and link unless the talk has its own title. New illustrations go in `files/design/art/`. Omit the art field to display the topic instead. Paper summaries use `home` on the homepage and `question` on Publications.

For upcoming talks use dates like `Jan 15, 2027`. The home page splits off the year. Set `locationFirst = true` for a host-first listing there. After a talk, move its event into the matching past group, shorten the date, and check the invitation in `index.qmd` if the number of talks changes.

From the project root with Quarto installed (tested with 1.7.31), run:

```sh
quarto render
quarto preview
```

After changing shared data, render the project again to refresh all affected pages. The four pages use the shared settings in `_academic.yml`, the HTML template, and a Quarto Lua filter. They require no separate package install or JavaScript build. Other pages retain their original theme. The GitHub Pages output directory and site URL remain in `_quarto.yml`.

# Emory REU Computational Mathematics for Data Science Website

This repository holds the source files of the [REU website](https://www.math.emory.edu/site/cmds-reuret/). [Hugo](https://gohugo.io/) turns the files into web pages. A maintainer then uploads the pages with `publish.sh`. Pushing to GitHub does not change the live site.

The site is led by Levon Nurbekyan and Matthias Chung. From 2021 to 2023 the program also included a Research Experiences for Teachers (RET) site, which is why "ret" remains in some names and links.

## Suggesting a change

Students and mentors can fix a page without installing anything. Open the file on GitHub, edit it in the browser, and submit a pull request. A maintainer merges it and publishes the site. For urgent changes, email levon.nurbekyan@emory.edu.

## Maintaining the site

### Access

Maintainers need write access to this repository and permission to publish. Ask the site leads for both, and for the publishing settings described below.

### Install

On macOS with [Homebrew](https://brew.sh/):

```bash
brew install hugo go git
git clone https://github.com/EmoryMLIP/emory-reu-ret-website.git
cd emory-reu-ret-website
```

On other systems, see the [Hugo installation guide](https://gohugo.io/installation/) and choose the **extended** edition. Version 0.148.2 is tested. The theme needs at least 0.119.0. Hugo uses Go to download the theme on the first build.

### Preview

```bash
hugo server
```

Open the address it prints. The page reloads when you save a file. Posts dated in the future stay hidden unless you add `--buildFuture`.

To preview an upcoming season, including draft projects and the draft call for applications, run `hugo server --buildDrafts --buildFuture`. A season can define its menu entry in `content/summerYYYY/index.md` so that the link appears only when Hugo builds that page.

### Where things are

| Content | Location |
| --- | --- |
| Home page: welcome, news box, recent projects, funding, contact | `content/home/` |
| Information for applicants | `content/apply/index.md` |
| Program description and list of themes | `content/overview/index.md` |
| One season: theme, dates, projects, cohort activities | `content/summerYYYY/` |
| Project pages with their images and PDFs | `content/projects/YYYY-topic/` |
| Site leads, mentors, and participants | `content/people/` |
| News posts and calls for applications | `content/news/` |
| Publications | `content/publications/` |
| Menu | `config/_default/menus.yaml` |
| Site title, description, footer | `config/_default/config.yaml`, `params.yaml` |

A project appears on a season page when its `tags` contain `"Summer YYYY"`. The home page shows only the newest news post. Compress images before adding them. Do not commit `public/` or `resources/`.

### Listing mentors

Edit the lists in `content/people/`: `leadership.md` (site leads), `currentmentors.md`, and `mentors.md` (previous mentors). Write one line per person between `{{< people >}}` and `{{< /people >}}`. Do not add titles or bios, because they go out of date.

```markdown
{{< person name="First Last" url="https://example.edu/~flast/" photo="flast" >}}
{{< person name="First Last" >}}
```

`url` is the person's own website. `photo` is the name of a folder in `content/authors/` that holds an image called `avatar.jpg` or `avatar.png`. Both are optional. Without a photo, the page shows a generic icon. Ask people before you publish their photo.

To add a photo, create `content/authors/flast/` with the image and an `_index.md` copied from another folder there.

### Season turnover checklist

Close season Y (August to November):

1. Collect from each team: page text, poster, slides, video, code link, and permission to list names.
2. Replace the proposal text in `content/projects/Y-*/` with the results.
3. Add `content/people/Y-participants.md`. Copy last year's file and lower `weight` so that the new list comes first.
4. Add a recap post in `content/news/`.
5. Set `tag` in `content/home/featured.md` to `"Summer Y"` once the project pages show results.
6. Move Y under `past-years` in `menus.yaml` and raise the weights of the older years. Remove the season page's own menu entry if it has one.
7. Mark applications as closed in `content/apply/index.md` and `content/summerY/dates.md`, and remove the old application link from the Apply page. Leave `content/news/Y-CfA.md` as published, because the news archive keeps past calls unchanged.

Open season Y+1 (early December, only after funding is confirmed):

1. Settle the theme, dates, application link (NSF ETAP), stipend and travel support, housing, mentors, projects, contact person, and award number.
2. Copy `content/summerY/` to `content/summerY+1/` and update every file, including the tag in `projects.md`.
3. Check that the new year appears before Past Years. If the season page defines its own menu entry, avoid adding a second one in `menus.yaml`.
4. Update `content/apply/index.md`: year, link, deadlines, program dates, stipend, contact.
5. Add the theme to `content/overview/index.md`, worded exactly as in `theme.md`.
6. Update `content/people/currentmentors.md` (title and names) and move last year's mentors to `mentors.md`.
7. Add `content/news/Y+1-CfA.md`.
8. Check `content/home/contact.md` and `content/home/funding.md`.
9. Search for leftovers with `grep -rn "Y" config content/home content/apply content/overview content/people`, using the old year for Y.
10. Set `draft: false` on the season page, projects, and call when ready. Preview without `--buildDrafts`, commit, push, and publish. Commit before publishing so that GitHub always matches the live site.

If the next season is not confirmed, say on the Apply page that it is subject to funding, and give no dates.

### Publish

Create a file `.publish.env` in the main folder with the values you received from the site leads:

```bash
PUBLISH_USER=...
PUBLISH_HOST=...
PUBLISH_DIR=...
```

Git ignores this file. This repository is public, so never commit server names, paths or account names.

```bash
git pull
git status          # should show no uncommitted changes
./publish.sh
```

The script builds the site into an empty `public/`, stops if the build fails, and lists every file it would change or delete on the server. Nothing is uploaded until you type `yes`. Read the lines that start with `*deleting`: the script removes everything on the server that is not part of the site, except `.htaccess` files.

Check `PUBLISH_DIR` carefully, because other files in that directory would be deleted.

## Theme

The site uses the [Wowchemy](https://wowchemy.com) research group template. Hugo downloads it as a module (see `go.mod`).

## Acknowledgements

This site is supported by the US National Science Foundation awards DMS-1751636, DMS-2051019, and DMS-2349534. Any opinions, findings, and conclusions or recommendations expressed on this website are those of the author(s) and do not necessarily reflect the views of the funding agency.

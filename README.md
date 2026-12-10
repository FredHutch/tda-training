# tda-training

## Getting Started

1. Install [Zola](https://www.getzola.org/documentation/getting-started/installation/).
   On macOS, use `brew install zola` (or `brew upgrade zola` if already installed).
   The site targets Zola 0.23.x and has been tested with **0.23.6**.

2. Clone this repo, `cd` into it, and run `zola serve`.

3. Navigate to <http://localhost:1111/> to see the site.

Python and uv are only needed for the optional template-formatting tools below,
not to build or serve the site.

## Checking the site

```sh
zola build
zola check --skip-external-links
```

Run `zola check` without the flag to also check external Markdown links. That
requires network access and may report unavailable or access-restricted sites.
The link checker does not validate every URL in templates or TOML content fields.

### Compatibility notes

- Zola 0.22 replaced the old `highlight_code` setting with a
  `[markdown.highlighting]` table. Heading anchors belong under `[markdown]`.
- Zola 0.23 uses Tera 2 components instead of macros and imports. Shared
  components live in `templates/components/`; pass their context explicitly.
  These templates do not support Zola 0.22 or earlier.
- `config.toml` is still supported by Zola; renaming it is not required.
- The production `base_url` is `https://tda-training.fredhutch.org`. Internal
  links are root-relative (for example `/courses/`), so the site must be served
  from the root of that domain.

## Making changes

Assuming you've already run `zola serve`, all changes should be immediately reflected on the site after saving the changes you've made. If you don't see the changes, kill the server and restart it.

## Google Analytics

GA4 is configured with `google_analytics_id` and `google_analytics_hostname`
under `[extra]` in `config.toml`. The measurement ID is public, not a secret.
Set the ID to an empty string to disable analytics.

The shared `templates/base.html` adds the Google tag to every content page
during `zola build`. It is omitted during `zola serve`. At runtime, the tag
loads only on the configured hostname, so locally opened builds and preview
deployments on other hosts do not send analytics. New page templates should
inherit from `base.html` (directly or through `training-base.html`).

## Repository Structure

There are three major directories to know about when editing content for this site:

```
├── content
│   ├── *.md (markdown content)
├── data
│   └── sidebar.toml
├── static
│   ├── images (place any images here)
├── templates
│   ├── *.html (these files contain html, css, javascript, and tera (similar to jinja) templates)
```

## Content

- This concerns all files in `content/`
- The front matter of each content file uses TOML (<https://toml.io/en/>)
- Any fields ending in `_md` are rendered as markdown
- The homepage for the entire site lives in a special content file named `_index.md`
- Landing pages for directories within `content` are defined in a `_index.md` file

Specific content pages:

- Training
  - Classes and Workshops: `content/classes-workshop.md`
  - Class Schedule: `content/class-schedule.md`
  - Teach Yourself: `content/teach-yourself.md`
- Individual course pages are in: `content/courses/`
- Learning Communities: `content/learning-communities.md`
- Connect With Us: `content/connect.md`
- About Us: `content/about/_index.md`

## Sidebar

Commonly used elements in the sidebar are in the `data/sidebar.toml` file.

## Images

Put images in `static/images/`, the path to the file in your content file, and reference the image in the associated template file.

## Navbar

The navbar details are defined in `config.toml`. There you can change the name of navbar items (called `title`). Changing the `url` should be avoided unless you also change the file name of the associated template file.

## Formatting

This repo has some formatting tools that are specific to the [Zed editor](https://zed.dev/) for formatting html and Jinja templating together. The major goal with this is to have consistent formatting for html/jinja content across different people editing the files.

This only concerns you if you are editing `*.html` files.

In addition, you do not need to worry about this if you have pure HTML in the `*.html` files you're editing.

Install [uv](https://docs.astral.sh/uv/getting-started/installation/) first
(`brew install uv` on macOS), then run:

```sh
bash ./install-formatting.sh
```

This installs [djLint](https://pypi.org/project/djlint/) into the project's
`.venv` using `uv.lock`, tests the formatter, and writes `.zed/settings.json`
(backing up any existing settings). It does not install or replace global Python
tools. Python 3.11 or newer is required; uv can download a suitable interpreter
if one is not installed.

Dependencies and djLint options live in `pyproject.toml`. The old `uv.toml` was
not valid uv configuration and has been replaced. To install the formatter
without configuring Zed:

```sh
uv sync --locked --group formatting
```

To check the tooling, including building a temporary copy of the site after
formatting every template:

```sh
uv run --locked --group formatting python scripts/test-tooling.py
```

To upgrade djLint deliberately, update its pin in `pyproject.toml`, run
`uv lock`, and rerun the tooling check. Commit `pyproject.toml` and `uv.lock`
together. Generated site files, virtual environments, and local Zed settings
are ignored by Git.

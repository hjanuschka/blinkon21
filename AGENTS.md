# AGENTS.md - BlinkOn 21 Talk: Closing the Loop in Chromium Dev

## What is this

A single-file HTML slide deck for a 5-10 minute breakout talk at BlinkOn 21.
Speaker: Helmut Januschka (@hjanuschka).

Live: https://hjanuschka.github.io/blinkon21/
Repo: https://github.com/hjanuschka/blinkon21

## Project structure

```
slides/master.md          # Ordered list of slides (source of truth for slide order)
slides/*.md               # One markdown file per slide
index.template.html       # HTML shell: CSS theme + JS keyboard navigation
build_slides.py           # Builds index.html from template + slide markdown files
index.html                # Generated output (do not edit directly)
img/                      # Screenshot images (triage, pi-review, chromium-helper)
meme-fine.jpg             # "This is fine" meme
meme-context.jpg          # "Just google it" meme
publish.sh                # Legacy publish script (repo is now GitHub Pages directly)
```

## How to edit

1. Edit any `slides/*.md` file
2. To reorder, add, or remove slides: edit `slides/master.md`
3. Rebuild:

```bash
python3 build_slides.py
```

4. Preview locally:

```bash
python3 -m http.server 8000
# open http://localhost:8000/index.html
```

5. Commit and push (GitHub Pages deploys automatically):

```bash
git add index.html slides/whatever-changed.md
git commit -m "description"
git push
```

## Build system

- `build_slides.py` reads `slides/master.md` for slide order
- Each `.md` file becomes one `<section class="slide">` in the output
- Markdown inside `<div>` tags is processed (auto-injected `markdown="1"`)
- SVG blocks, `loop-card`, `timeline-h`, `six-grid`, `flow-steps`, `img-grid` divs are protected from markdown processing to preserve inline HTML
- Requires Python `markdown` package (with `extra`, `sane_lists`, `md_in_html` extensions)

## Slide navigation (in browser)

- Right / Space / PageDown: next slide
- Left / PageUp: previous slide
- Home / End: first / last slide
- F: toggle fullscreen
- Slide number shown top-right
- Progress bar at bottom

## Theme

- Dark background: `#121212`, cards `#1e1e1e`
- Font: JetBrains Mono (Google Fonts)
- Accent: `#ffc107` (amber)
- Google brand colors for the 360 diagram: `#4285f4` `#ea4335` `#fbbc05` `#34a853`
- CSS classes: `.box`, `.two-col`, `.three-col`, `.quote-card`, `.highlight-box`, `.accent`, `.white`, `.muted`, `.small`, `.big`, `.kicker`, `.pill`

## Rules

- **No em dashes or double dashes.** Use colons, commas, or periods instead.
- **No walls of text.** Short bullet points. This is projected on a beamer.
- **No `git add -a` or `git add .`.** Always add files explicitly.
- **Do not edit `index.html` directly.** Edit slides/*.md and rebuild.
- **Images go in `img/`.** Reference as `img/filename.png` in slide markdown.
- Keep slide content scannable in under 5 seconds per slide.

## Current slide order (21 slides)

1. Title: Closing the Loop in Chromium Dev
2. About me: Helmut Januschka
3. Quote: Tobi Lutke / Shopify memo
4. Quote: Eric Schmidt on specifying problems
5. Meme: C-level FOMO ("this is fine")
6. Coding agents are the missing link (before/after + Pi)
7. Agents are as smart as you prepare them (meme + eng manager skills)
8. What does the junior dev need to close the loop
9. The 360 diagram (SVG circle, Google colors, 6 nodes + Agent center)
10. What each context source gives the agent (6-card grid)
11. What changes when the loop closes (before/after)
12. Real example: issue 456383409 / CL 7643688 (horizontal flow)
13. How I do this with a day job (constraints + setup)
14. Triage dashboard screenshot (Gerrit view)
15. Triage work queue screenshot
16. Triage multi-view (GitHub, email, TODOs, tools - 2x2 grid)
17. ch CLI screenshot (Chromium Helper)
18. Pi review extension screenshots
19. My predictions (what is coming / what stays)
20. Honest gaps (ClusterFuzz, multi-CL, spec, design docs)
21. Thanks + contact + "unslop consultant" joke

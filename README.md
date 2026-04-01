# BlinkOn 21 talk draft

Yes, this is now markdown-first.

- One file per slide in `slides/`
- One `slides/master.md` file controls order
- `index.html` is generated

## Files

- `slides/master.md` - ordered slide list
- `slides/*.md` - slide content
- `index.template.html` - deck shell (CSS + JS + keyboard nav)
- `build_slides.py` - builds final `index.html`

## Edit workflow

1. Edit any slide markdown file
2. Reorder slides in `slides/master.md` if needed
3. Rebuild:

```bash
python3 build_slides.py
```

4. Serve and open:

```bash
python3 -m http.server 8000
```

Open `http://localhost:8000/index.html`

## Navigation

- Right / Space / PageDown: next slide
- Left / PageUp: previous slide
- Home / End: jump to first/last slide
- F: toggle fullscreen

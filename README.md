# Sales Deck of Zerocracy

[![make](https://github.com/zerocracy/sales-deck/actions/workflows/latexmk.yml/badge.svg)](https://github.com/zerocracy/sales-deck/actions/workflows/latexmk.yml)

This is the
[PDF](https://zerocracy.github.io/sales-deck/sales-deck.pdf).

To build it, just run:

```bash
make
```

Make refreshes `logo.svg` and `palette.css` from the Zerocracy website and
generates `palette.tex` before checking whether the PDFs need rebuilding.
Unchanged files keep their timestamps.

You need to have
[`aspell`](http://aspell.net/),
LaTeX (with packages from [`DEPENDS.txt`](DEPENDS.txt)),
[`texsc`](https://rubygems.org/gems/texsc),
and
[`texqc`](https://rubygems.org/gems/texqc)
installed.

On macOS, install the download and SVG tools and the three fonts
used by `pitch.cls`. Put [Homebrew's GNU Make](https://formulae.brew.sh/formula/make)
first on the current shell's path so the asset tests also use it
when they call `make` again.

```bash
brew install aspell make texlive wget
brew install --cask inkscape font-pt-mono font-pt-sans font-pt-serif
gem install texsc texqc
export PATH="$(brew --prefix make)/libexec/gnubin:$PATH"
make
```

Linux (Ubuntu/Debian):

```bash
sudo apt-get install aspell make wget latexmk inkscape texlive-xetex texlive-fonts-extra
gem install texsc texqc
```

The asset refresh regressions can also run without LaTeX: `make test-assets`.

After `make`, `bash test-fonts.sh` uses `pdffonts` from Poppler to check
that both PDFs set their text in PT Sans and that the sales deck keeps
PT Mono for URLs.

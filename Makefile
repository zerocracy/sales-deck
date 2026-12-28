# SPDX-FileCopyrightText: Copyright (c) 2024-2025 Zerocracy
# SPDX-License-Identifier: MIT

.SHELLFLAGS=-e -o pipefail -c
.ONESHELL:
SHELL=bash
.PHONY: test-incremental-build all test test-assets clean FORCE

all: sales-deck.pdf founder-pitch.pdf

sales-deck.pdf founder-pitch.pdf: .latexmkrc

logo.svg: FORCE
	temp=$$(mktemp "$@.XXXXXX")
	trap 'rm -f "$${temp}"' EXIT
	wget --quiet -O "$${temp}" https://www.zerocracy.com/svg/logo.svg
	test -s "$${temp}"
	if ! cmp -s "$${temp}" "$@"; then
		mv "$${temp}" "$@"
	fi

palette.css: FORCE
	temp=$$(mktemp "$@.XXXXXX")
	trap 'rm -f "$${temp}"' EXIT
	wget --quiet -O "$${temp}" https://www.zerocracy.com/css/palette.css
	test -s "$${temp}"
	if ! cmp -s "$${temp}" "$@"; then
		mv "$${temp}" "$@"
	fi

palette.tex: palette.css Makefile
	temp=$$(mktemp "$@.XXXXXX")
	trap 'rm -f "$${temp}"' EXIT
	grep -oE '\.[a-zA-Z0-9_-]+\{color:#([[:xdigit:]]{3}|[[:xdigit:]]{6})([[:space:];}!/]|$$)' < "$<" | \
	  sed -E 's/\{color:#/ /; s/^\.//; s/[[:space:];}!\/]$$//' | \
	  awk '{ hex=$$2; if (length(hex) == 3) { gsub(/./, "&&", hex) } printf "\\definecolor{%s}{HTML}{%s}\n", $$1, hex }' > "$$temp"
	if ! cmp -s "$${temp}" "$@"; then
		mv "$${temp}" "$@"
	fi

%.pdf: %.tex logo.svg palette.tex pitch.cls
	latexmk -pdf -latexoption=-interaction=errorstopmode -latexoption=-halt-on-error $<

test: test-assets test-incremental-build

test-assets:
	bash test-assets.sh

FORCE:

clean:
	rm -f -- sales-deck.pdf founder-pitch.pdf
	git clean -dfX -e .opencode/

test-incremental-build:
	bash test-incremental-build.sh Makefile

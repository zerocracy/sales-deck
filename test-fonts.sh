#!/usr/bin/env bash
# SPDX-FileCopyrightText: Copyright (c) 2024-2025 Zerocracy
# SPDX-License-Identifier: MIT
set -euo pipefail

# Prints the fonts embedded in a PDF, without their subset prefixes.
fonts() {
    pdffonts "$1" | tail -n +3 | awk '{ print $1 }' | sed -E 's/^[A-Z]{6}\+//'
}

for pdf in sales-deck.pdf founder-pitch.pdf; do
    embedded=$(fonts "${pdf}")
    if ! grep -q '^PTSans-' <<< "${embedded}"; then
        printf '%s sets no text in PT Sans:\n%s\n' "${pdf}" "${embedded}" >&2
        exit 1
    fi
    if grep -q '^PTSerif-' <<< "${embedded}"; then
        printf '%s sets text in PT Serif:\n%s\n' "${pdf}" "${embedded}" >&2
        exit 1
    fi
done
embedded=$(fonts sales-deck.pdf)
if ! grep -q '^PTMono-' <<< "${embedded}"; then
    printf 'sales-deck.pdf sets no URL in PT Mono:\n%s\n' "${embedded}" >&2
    exit 1
fi
echo 'PASS: both decks set their text in PT Sans, and the sales deck keeps PT Mono for URLs'

#!/usr/bin/env bash
# Build the PDF editions from the Markdown in paper/.
#
# Usage: tools/build-pdf.sh [EN] [RU]        (both languages by default)
#
# Needs pandoc 3.x, WeasyPrint 66 or later, and the Noto Serif, Noto Sans, Noto Sans Mono and Noto Sans Math fonts.
# Set PANDOC and WEASYPRINT if the programs are not on PATH. Output: paper/CyberSocium_Foundation_<LANG>_v<version>.pdf
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
pandoc=${PANDOC:-pandoc}
weasyprint=${WEASYPRINT:-weasyprint}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Without these fonts the PDF still builds, but with other metrics or empty boxes instead of symbols.
for font in 'Noto Serif' 'Noto Sans' 'Noto Sans Mono' 'Noto Sans Math'; do
  [[ -n $(fc-list ":family=$font" file) ]] || { echo "Missing font: $font" >&2; exit 1; }
done

(( $# )) || set -- EN RU
for lang; do
  source=$root/paper/CyberSocium_Foundation_$lang.md
  version=$(sed -nE 's/^\*\*(Version|Версия):\*\* *([0-9.]+) *$/\2/p' "$source")
  [[ -n $version ]] || { echo "No version in $source" >&2; exit 1; }
  target=$root/paper/CyberSocium_Foundation_${lang}_v$version.pdf

  # The source misses a few code fences and indents two others, which turns whole sections inside out.
  # Add them where the text is not already inside a block, so the script keeps working once the source is fixed.
  awk '
    /^ +```$/ { sub(/^ +/, "") }
    /^  (MolochDAO \(2019\)|Key mechanism: all revenues|Ключевой механизм: все доходы)/ && !open { print "```"; open = 1 }
    /^\*\*Распределение доходов:\*\*/ && open { print "```\n"; open = 0 }
    /^```/ { open = !open }
    { print }
    END { if (open) { print "Unclosed code block" > "/dev/stderr"; exit 1 } }
  ' "$source" > "$work/$lang.md"

  # Dollar signs, tildes and colons are plain text in this paper, not math, strikeout or emoji.
  "$pandoc" --from gfm-tex_math_dollars-tex_math_gfm-strikeout-emoji-yaml_metadata_block --to html5 \
    --template "$root/tools/paper.html" --lua-filter "$root/tools/paper.lua" --metadata lang="${lang,,}" \
    --syntax-highlighting=none --wrap=none --output "$work/$lang.html" "$work/$lang.md"

  "$weasyprint" --quiet --base-url "$root/" --stylesheet "$root/tools/paper.css" --custom-metadata \
    "$work/$lang.html" "$work/$lang.pdf"
  mv "$work/$lang.pdf" "$target"
  echo "$target"
done

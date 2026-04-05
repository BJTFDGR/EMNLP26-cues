#!/bin/bash
# Build script for research proposal LaTeX project
export PATH="/home/xitongzhang/texlive/bin/x86_64-linux:$PATH"
cd "$(dirname "$0")"

echo "=== Pass 1 ==="
pdflatex -interaction=nonstopmode main.tex

echo "=== Biber ==="
biber main

echo "=== Pass 2 (resolve references/tables) ==="
pdflatex -interaction=nonstopmode main.tex

echo "=== Pass 3 (final) ==="
pdflatex -interaction=nonstopmode main.tex

echo ""
echo "Build complete. Fatal errors:"
grep "^!" main.log | head -20 || echo "(none)"
echo ""
ls -lh main.pdf

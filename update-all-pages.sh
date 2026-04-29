#!/bin/bash
echo "Starting page updates..."

# Count sections in each page
for f in /workspace/*.html; do
  count=$(grep -c '<section' "$f" 2>/dev/null || echo "0")
  echo "$(basename $f): $count sections"
done

echo ""
echo "Pages requiring updates based on prompt requirements:"
echo "- Service pages should have 5-9 sections"
echo "- Local SEO pages should have 10-14 sections"
echo "- Business pages: About (6-8), Contact (5), Pricing (7), FAQ (4), Blog (5)"

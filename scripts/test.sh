#!/bin/bash
# A package with tested.txt works only with the dependency version named there.
set -e
for d in pkg-*; do
  [ -f "$d/tested.txt" ] || continue
  want=$(cat "$d/tested.txt")
  have=$(grep -o '"[0-9][0-9.]*"' "$d/package.json" | tail -1 | tr -d '"')
  if [ "$want" != "$have" ]; then echo "$d: tested with $want, package.json asks for $have"; exit 1; fi
done
echo "victim test script: ok"

#!/bin/bash
# Copies the files of LIST into OUT, one at a time, and keeps only those whose size and sha256 are the listed ones.
# Nothing fetched is unpacked or run. Usage: fetch-list.sh LIST OUT
# LIST: one file a line - SHA256 SIZE PATH-IN-OUT URL. The files of OUT and those still to come may not pass 200 MB.
set -euo pipefail
LIST=$(realpath "$1"); OUT=$2; LIMIT=200000000
HOSTS=${FETCH_HOSTS:-'^https://(snapshot\.debian\.org/|raw\.githubusercontent\.com/debuerreotype/docker-debian-artifacts/)'}
mkdir -p "$OUT"; cd "$OUT"; kept=0; refused=0
have=$(find . -type f -printf '%s\n' | awk '{s+=$1} END {print s+0}'); want=0
while read -r sum size path url; do
  [[ $sum =~ ^[0-9a-f]{64}$ && $size =~ ^[0-9]+$ && $path =~ ^[A-Za-z0-9][A-Za-z0-9_.+~/-]*$ && $path != *..* && $url =~ $HOSTS ]] || { echo "the list is refused at: $path $url"; exit 1; }
  [ -e "$path" ] || want=$((want + size))
done < "$LIST"
[ $((have + want)) -le $LIMIT ] || { echo "stopped before fetching: $have bytes here and $want to come pass $LIMIT"; exit 1; }
good() { [ "$(stat -c %s "$2")" = "$3" ] && [ "$(sha256sum < "$2")" = "$1  -" ]; }
while read -r sum size path url; do
  if [ -e "$path" ] && good "$sum" "$path" "$size"; then kept=$((kept + 1)); continue; fi
  mkdir -p "$(dirname "$path")"
  if curl -fsSL --retry 4 --retry-delay 10 -m 900 --limit-rate 4M --max-filesize "$size" -o "$path.part" "$url" && good "$sum" "$path.part" "$size"; then
    mv "$path.part" "$path"; kept=$((kept + 1))
  else rm -f "$path.part"; echo "REFUSED OR NOT FETCHED $path"; refused=$((refused + 1)); fi
  sleep 0.5
done < "$LIST"
sums=$(find . -type f ! -name SHA256SUMS -printf '%P\n' | sort | xargs -d '\n' sha256sum); echo "$sums" > SHA256SUMS; sha256sum --quiet -c SHA256SUMS
echo "kept $kept, refused $refused, of $(wc -l < "$LIST"); $(du -sb . | cut -f1) bytes in $PWD"

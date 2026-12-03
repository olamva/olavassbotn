#!/bin/sh
url=${1:-https://ola-vassbotn.no/no}
origin=$(printf '%s' "$url" | sed -E 's#^(https?://[^/]+).*#\1#')
html=$(mktemp)
fetch() { curl -sSL --compressed -H 'Cache-Control: no-cache' -w '%{size_download}\t%{time_total}\t%{url_effective}\n' "$@"; }
{
	fetch -o "$html" "$url"
	grep -oE '/_astro/[^"]+' "$html" | sort -u | while read -r path; do fetch -o /dev/null "$origin$path"; done
} | awk -F'\t' '{ print; bytes += $1; secs += $2 } END { printf "%d\t%.3f\ttotal (bytes over the wire, seconds)\n", bytes, secs }'
rm -f "$html"

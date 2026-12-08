#!/bin/sh
url=${1:-https://ola-vassbotn.no/}
runs=${2:-7}
origin=$(printf '%s' "$url" | sed -E 's#^(https?://[^/]+).*#\1#')
urls="$url $(curl -sSL --compressed "$url" | grep -oE '/_(astro|next)/[^"\\]+' | sort -u | sed "s#^#$origin#")"
i=0
while [ "$i" -lt "$runs" ]; do
	curl -sSL --compressed -H 'Cache-Control: no-cache' -w '%{stderr}%{size_download} %{time_total}\n' $urls 2>&1 >/dev/null | awk '{ b += $1; t += $2 } END { printf "%d\t%.3f\n", b, t }'
	i=$((i + 1))
done | sort -k2 -n | awk '{ print; r[NR] = $0 } END { print r[int((NR + 1) / 2)] "\tmedian (bytes over the wire, seconds)" }'

#!/usr/bin/env bash

width=28
offset=0
last=""

while true; do
    title=$(playerctl metadata --format '{{xesam:artist}} - {{xesam:title}}' 2>/dev/null)
    [ -n "$title" ] || title="No media"

    if [[ "$title" != "$last" ]]; then
        last="$title"
        offset=0
    fi

    if (( ${#title} > width )); then
        gap="     •     "
        stream="${title}${gap}"
        len=${#stream}
        printf '%s\n' "${stream}${stream:0:width}" | cut -c "$((offset+1))-$((offset+width))"
        offset=$(( (offset + 1) % len ))
    else
        printf '%s\n' "$title"
        offset=0
    fi

    sleep 0.25
done

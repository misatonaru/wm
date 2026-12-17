#!/usr/bin/env bash

PLAYER="$(playerctl -l 2>/dev/null | head -n 1)"

if [[ -z "$PLAYER" ]]; then
    echo "󰝛  No player"
    exit 0
fi

STATUS="$(playerctl -p "$PLAYER" status 2>/dev/null)"
TITLE="$(playerctl -p "$PLAYER" metadata title 2>/dev/null)"
ARTIST="$(playerctl -p "$PLAYER" metadata artist 2>/dev/null)"

if [[ -z "$TITLE" ]]; then
    echo "󰝛  No media"
    exit 0
fi

if [[ "$STATUS" == "Playing" ]]; then
    ICON="󰏤"
else
    ICON="󰐊"
fi

echo "$ICON  ${ARTIST:+$ARTIST - }$TITLE"

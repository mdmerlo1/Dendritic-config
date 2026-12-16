#!/usr/bin/env bash

PERCENT="$1"
BARS="$2"
ICON="$3"
ICON2="$4"
COLOR="${5:-#FDF6D4}"

FILLED=$((PERCENT * BARS / 100))
EMPTY=$((BARS - FILLED))

FILLED_BAR=$(yes '█' | head -n "$FILLED" | tr -d '\n')
EMPTY_BAR=$(yes '▁' | head -n "$EMPTY" | tr -d '\n')

printf '{"text": "<span color=\\"%s\\">%s</span> %s %s", "tooltip": "%d%%"}' \
	"$COLOR" \
	"$ICON" \
	"$FILLED_BAR$EMPTY_BAR" \
	"$ICON2" \
	"$PERCENT"

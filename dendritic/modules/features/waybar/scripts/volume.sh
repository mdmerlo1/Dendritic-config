#!/usr/bin/env bash

# Get current volume and mute state
MUTE=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $3}')
DEVICE=$(wpctl inspect @DEFAULT_AUDIO_SINK@ | sed -n 's/.*device.profile.description = "\(.*\)".*/\1/p')

VOLUME=$(awk '{printf "%d", $2 * 100}' <<< "$(wpctl get-volume @DEFAULT_AUDIO_SINK@)")
ICON2=""

# Choose icon based on volume
if [[ "$MUTE" == "[MUTED]" ]]; then
	ICON=""
	COLOR="#8CFFFB"
	VOLUME="0"
elif (( VOLUME < 30 )); then
	ICON=""
elif (( VOLUME < 60 )); then
	ICON=""
elif (( VOLUME <= 100 )); then
	ICON=""
else
	ICON=""
fi

if [ "$DEVICE" == "Headphones" ]; then
	ICON2=""
fi

./scripts/bar.sh "$VOLUME" 12 "$ICON" "$ICON2" "$COLOR"

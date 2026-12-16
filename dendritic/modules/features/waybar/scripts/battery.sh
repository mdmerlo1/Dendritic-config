#!/bin/sh

PERCENT=$(cat /sys/class/power_supply/BAT0/capacity)
ADAPTER=$(ls /sys/class/power_supply | grep -i ac | head -n 1)
STATUS=$(cat /sys/class/power_supply/BAT0/status)
PLUGGED=$(cat /sys/class/power_supply/$ADAPTER/online)
SESSION=$(cat ./scripts/battery_session)

if (( "$PERCENT" < 15 )); then
	ICON=""
	COLOR="#8CFFFB"
	if (( "$SESSION" == 1 ));then
		notify-send " Low Battery"
		echo "0" > ./scripts/battery_session
	fi
elif (( "$PERCENT" < 40 )); then
	ICON=""
	echo "1" > ./scripts/battery_session
elif (( "$PERCENT" < 60 )); then
	ICON=""
elif (( "$PERCENT" < 80 )); then
	ICON=""
elif (( "$PERCENT" <= 100 )); then
	ICON=""
fi


if [ "$PLUGGED" == "1" ]; then
	ICON2=""
fi


if [ "$STATUS" == "Charging" ]; then
	ICON2=""
fi

./scripts/bar.sh "$PERCENT" 12 "$ICON" "$ICON2" "$COLOR"

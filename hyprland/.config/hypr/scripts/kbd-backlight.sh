#!/usr/bin/env bash

DEVICE="*kbd_backlight*"
MAX=$(brightnessctl -d "$DEVICE" max)
CURRENT=$(brightnessctl -d "$DEVICE" get)
HALF=$((MAX / 2))

if [ "$CURRENT" -eq 0 ]; then
    brightnessctl -d "$DEVICE" set "$HALF"
elif [ "$CURRENT" -lt "$MAX" ]; then
    brightnessctl -d "$DEVICE" set "$MAX"
else
    brightnessctl -d "$DEVICE" set 0
fi

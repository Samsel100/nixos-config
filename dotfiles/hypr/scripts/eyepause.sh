#!/usr/bin/env bash

WORK_TIME=1200
BREAK_TIME=20

while true; do
    sleep "$WORK_TIME"

    notify-send \
        -u normal \
        "Eye break" \
        "Look at something at least 6 meters away for 20 seconds."

    mpv --no-video ~/nixos-config/assets/notification.oga

    sleep "$BREAK_TIME"

    notify-send \
    -u normal \
    "Eye break complete" \
    "Enjoy your fresh eyes!"

    mpv --no-video ~/nixos-config/assets/notification.oga
done
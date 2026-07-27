#!/usr/bin/env bash

DDC_STEP=20
BACKLIGHT_STEP=5

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 --inc|--dec"
    exit 1
fi

case "$1" in
    --inc)
        DDC_ARG="+ $DDC_STEP"
        BRIGHTNESSCTL_ARG="+${BACKLIGHT_STEP}%"
        ;;
    --dec)
        DDC_ARG="- $DDC_STEP"
        BRIGHTNESSCTL_ARG="${BACKLIGHT_STEP}%-"
        ;;
    *)
        echo "Usage: $0 --inc|--dec"
        exit 1
        ;;
esac

mapfile -t DISPLAYS < <(
    ddcutil detect 2>/dev/null | awk '/Display [0-9]+/ {print $2}'
)

if (( ${#DISPLAYS[@]} > 0 )); then
    for display in "${DISPLAYS[@]}"; do
        current=$(ddcutil --display="$display" getvcp 10 2>/dev/null |
            sed -n 's/.*current value = *\([0-9]\+\).*/\1/p')

        if [[ -n "$current" ]]; then
            if [[ "$1" == "--dec" && "$current" -le 5 ]]; then
                continue
            fi

            if [[ "$1" == "--dec" && $((current - DDC_STEP)) -lt 5 ]]; then
                ddcutil --display="$display" setvcp 10 5 >/dev/null
            else
                ddcutil --display="$display" setvcp 10 $DDC_ARG >/dev/null
            fi
        fi
    done
else
    if [[ "$1" == "--dec" ]]; then
        current=$(brightnessctl g)
        max=$(brightnessctl m)

        current_percent=$(( current * 100 / max ))

        if (( current_percent <= 5 )); then
            exit 0
        elif (( current_percent - BACKLIGHT_STEP < 5 )); then
            brightnessctl set 5%
        else
            brightnessctl set "$BRIGHTNESSCTL_ARG"
        fi
    else
        brightnessctl set "$BRIGHTNESSCTL_ARG"
    fi
fi
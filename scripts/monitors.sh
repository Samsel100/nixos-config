#!/usr/bin/env bash

sleep 2

if umbriel outputs | grep -q 'HDMI-A-1'; then
    umbriel msg output-disable eDP-1
else
    umbriel msg output-enable eDP-1
fi

#!/bin/bash
# Get volume percentage
volume=$(amixer get Master | grep -oE '[0-9]+%' | head -n 1)
# Check if muted
mute=$(amixer get Master | grep -oE '\[off\]' | head -n 1)

if [ "$mute" == "[off]" ]; then
    echo "Muted"
else
    echo "$volume"
fi

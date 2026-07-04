#!/bin/bash

while true; do
    CHARGING=$(cat /sys/class/power_supply/ADP1/online)
    
    BATTERY_LEVEL=$(cat /sys/class/power_supply/BAT0/capacity)
    
    CURRENT_PROFILE=$(powerprofilesctl get)

    if [ "$CHARGING" -eq 1 ]; then
        if [ "$CURRENT_PROFILE" != "performance" ]; then
            powerprofilesctl set performance
        fi
    else
        if [ "$BATTERY_LEVEL" -lt 30 ]; then
            if [ "$CURRENT_PROFILE" != "power-saver" ]; then
                powerprofilesctl set power-saver
            fi
        else
            if [ "$CURRENT_PROFILE" != "balanced" ]; then
                powerprofilesctl set balanced
            fi
        fi
    fi

    sleep 5
done

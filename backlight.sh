#!/bin/bash

MAX=$(brightnessctl m)
MIN=1
set -e
current=$(brightnessctl g)
new="$current"
val=$(printf "%.0f" $(echo "$MAX*0.1" | bc))
if [ "$1" = "up" ]; then
    new=$(( current + $val ))
elif [ "$1" = "down" ]; then
    new=$(( current - $val ))
else
    echo "Expected 'up' or 'down' as argument to adjust display brightness."
    exit 1
fi
if [ $new -gt $MAX ]; then
    new=$MAX
elif [ $new -lt $MIN ]; then
    new=$MIN
fi
printf "%.0f%%\n" $(echo "$new/$MAX*100" | bc -l)
brightnessctl s $new

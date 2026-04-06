#!/bin/bash
# Linux Joke Terminal App v1.0
# Author: risotto-slackware
# Fun random colors!

# Load jokes
mapfile -t jokes < "$(dirname "$0")/jokes.txt"

# Random joke
rand=$(( RANDOM % ${#jokes[@]} ))
joke="${jokes[$rand]}"

# Array of fun colors
colors=(
"\033[1;31m"  # red
"\033[1;32m"  # green
"\033[1;33m"  # yellow
"\033[1;34m"  # blue
"\033[1;35m"  # magenta
"\033[1;36m"  # cyan
"\033[1;37m"  # white
)

# Random color
color="${colors[$(( RANDOM % ${#colors[@]} ))]}"

# Print joke with color and borders
border="****************************************"
echo -e "$color$border"
echo -e "* $joke *"
echo -e "$border\033[0m"

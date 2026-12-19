#!/usr/bin/env bash

# Pick the available Chromium binary once
if [ -x /usr/bin/chromium ]; then
    BROWSER="/usr/bin/chromium"
elif [ -x /usr/bin/chromium-browser ]; then
    BROWSER="/usr/bin/chromium-browser"
else
    BROWSER="xdg-open" # Fallback to default browser
fi

# Define bookmarks as "Label|URL"
BOOKMARKS=(
    "🌐 Honey Dashboard|http://fedora/"
    "🌐 Dockhand|http://fedora:3000/"
)

# Argos top bar title
echo "Bookmarks"
echo "---"

# Loop through and generate menu items
for entry in "${BOOKMARKS[@]}"; do
    NAME="${entry%%|*}"
    URL="${entry#*|}"
    echo "$NAME | bash='$BROWSER \"$URL\"' terminal=false"
done


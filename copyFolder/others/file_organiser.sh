#!/bin/bash

# Ensure destination directories exist
mkdir -p images videos docs others

# Iterate over items in the current directory
for file in *; do
  # Check if the item is a file AND not one of our destination directories
  if [ -f "$file" ]; then
    case "$file" in
      *.jpg|*.png) mv "$file" images/ ;;
      *.mp4|*.mkv) mv "$file" videos/ ;;
      *.pdf|*.txt) mv "$file" docs/ ;;
      *) mv "$file" others/ ;;
    esac
  fi
done

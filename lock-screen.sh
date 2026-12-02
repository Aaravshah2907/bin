#!/bin/bash

# Native macOS Lock Screen shortcut (Cmd+Ctrl+Q) avoids fragile Spotlight/launcher keychains
osascript -e 'tell application "System Events" to keystroke "q" using {command down, control down}'

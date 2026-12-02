#!/bin/bash
# kando-switch-audio.sh: Switches audio output and triggers macOS notification
SWITCHER="/opt/homebrew/bin/SwitchAudioSource"

if [ ! -x "$SWITCHER" ]; then
    osascript -e 'display notification "SwitchAudioSource not installed" with title "Audio Switcher"'
    exit 1
fi

TARGET="$1"

case "$TARGET" in
    rockerz)
        DEVICE="Rockerz 650 Pro"
        ;;
    wired)
        DEVICE="External Headphones"
        ;;
    speakers)
        DEVICE="MacBook Air Speakers"
        ;;
    toggle-mute)
        CURRENT_VOL=$($SWITCHER -m -t input 2>/dev/null)
        if [ "$CURRENT_VOL" = "muted" ]; then
            $SWITCHER -m uncheck -t input
            osascript -e 'display notification "Microphone Unmuted" with title "Audio Control"'
        else
            $SWITCHER -m check -t input
            osascript -e 'display notification "Microphone Muted" with title "Audio Control"'
        fi
        exit 0
        ;;
    *)
        DEVICE="$TARGET"
        ;;
esac

OUTPUT=$($SWITCHER -s "$DEVICE" -t output 2>&1)
if [ $? -eq 0 ]; then
    osascript -e "display notification \"Switched to $DEVICE\" with title \"Audio Output\""
else
    osascript -e "display notification \"Could not connect to $DEVICE. Ensure it is paired and turned on.\" with title \"Audio Output Error\""
fi

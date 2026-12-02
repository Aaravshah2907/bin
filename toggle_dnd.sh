#!/bin/bash

# Close stdin so detached GUI runners (e.g. Kando) don't hang waiting on TTY input
/usr/bin/shortcuts run "Set Focus" </dev/null >/dev/null 2>&1

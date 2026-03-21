#!/bin/bash

rsync_copy_src=$(echo -e "${NAUTILUS_SCRIPT_SELECTED_FILE_PATHS// /\\ }" | tr '\n' ' ')
rsync_copy_dest=$(zenity --file-selection --directory --title="Copy destination")

# Exit cleanly if the user cancels the zenity dialog
if [ -z "$rsync_copy_dest" ]; then
    exit 0
fi

# Open a new terminal to run rsync and display its native progress output
gnome-terminal -- bash -c "eval rsync -av --info=progress2 $rsync_copy_src '$rsync_copy_dest'"

notify-send 'rsync-nautilus' 'Copying files finished.'

#!/bin/bash
cd "$(dirname "$0")" || exit 1
mkdir -p databases
for f in ./*.sh; do
    case $f in ./main.sh|./sql.sh|./gui.sh) continue ;; esac
    source "$f"
done
gui_main_menu

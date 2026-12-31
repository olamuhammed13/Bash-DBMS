#!/bin/bash
cd "$(dirname "$0")" || exit 1
mkdir -p databases

for f in ./*.sh; do
    [[ $f == ./main.sh ]] && continue
    [[ $f == ./sql.sh || $f == ./gui.sh ]] && continue
    source "$f"
done

main_menu

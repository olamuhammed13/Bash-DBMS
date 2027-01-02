show_table() {      # $1 = table
    local meta="$DB/$1.meta" data="$DB/$1.data"
    [[ -n $DB && -f $meta ]] || { echo "Table not found"; return 1; }

    { cut -d'|' -f1 "$meta" | paste -sd'|' -; cat "$data"; } |
        awk -F'|' '{ for (i = 1; i <= NF; i++) printf "%-15s", $i; print "" }'
}

select_rows() {
    local table
    read -rp "Table name: " table
    show_table "$table"
}

sql_select_rows() {      # SELECT * FROM st;
    local table
    read -r _ _ _ table _ <<< "${1%;}"
    show_table "$table"
}

gui_select_rows() {
    local table
    table=$(zenity --entry --text="Table name:") || return
    show_table "$table" | zenity --text-info --title="$table" --width=600 --height=400
}


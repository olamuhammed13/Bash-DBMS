drop_table() {
    local table answer
    read -r -p "Table name: " table
    if ! valid_name "$table" || [[ ! -f "$DB/$table.meta" ]]; then
        echo "Table not found"
        return 1
    fi
    read -r -p "Drop $table? (y/n): " answer
    [[ $answer == [yY] ]] || return 0
    rm -- "$DB/$table.meta" "$DB/$table.data"
    echo "Table dropped"
}
sql_drop_table() {      # DROP TABLE name;
    local w1 w2 table
    read -r w1 w2 table <<< "${1%;}"
    if [[ -z $DB ]]; then echo "Connect to a database first"; return 1; fi
    drop_table <<< "$table"$'\ny'
}
gui_drop_table() {
    local table result
    if [[ -z $DB ]]; then zenity --error --text="Connect to a database first"; return 1; fi
    table=$(zenity --entry --title="Drop Table" --text="Table name:") || return
    zenity --question --text="Drop $table?" || return
    result=$(drop_table <<< "$table"$'\ny')
    zenity --info --text="$result"
}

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
sql_drop_table() {
    echo "TODO: sql_drop_table"
}

gui_drop_table() {
    echo "TODO: gui_drop_table"
}


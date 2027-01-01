delete_row() {
    local table key
    read -r -p "Table name: " table
    if ! valid_name "$table" || [[ ! -f "$DB/$table.data" ]]; then
        echo "Table not found"
        return 1
    fi
    read -r -p "Primary key to delete: " key
    if ! pk_exists "$table" "$key"; then
        echo "Row not found"
        return 1
    fi
    awk -F'|' -v key="$key" '$1 "" != key ""' "$DB/$table.data" > "$DB/$table.tmp" &&
        mv -- "$DB/$table.tmp" "$DB/$table.data"
    echo "Row deleted"
}
sql_delete_row() {
    echo "TODO: sql_delete_row"
}

gui_delete_row() {
    echo "TODO: gui_delete_row"
}


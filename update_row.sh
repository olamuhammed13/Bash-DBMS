update_row() {
    local table key column value num type
    read -r -p "Table name: " table
    if ! valid_name "$table" || [[ ! -f "$DB/$table.meta" ]]; then
        echo "Table not found"
        return 1
    fi
    read -r -p "Primary key: " key
    if ! pk_exists "$table" "$key"; then
        echo "Row not found"
        return 1
    fi
    read -r -p "Column name: " column
    read -r num type < <(awk -F'|' -v c="$column" '$1 == c {print NR, $2}' "$DB/$table.meta")
    if [[ -z $num ]]; then
        echo "Column not found"
        return 1
    fi
    read -r -p "New value: " value
    if ! valid_value "$value" "$type"; then
        echo "Invalid value"
        return 1
    fi
    if [[ $num == 1 && $value != "$key" ]] && pk_exists "$table" "$value"; then
        echo "Primary key already exists"
        return 1
    fi
    val="$value" awk -F'|' -v OFS='|' -v key="$key" -v n="$num" '$1 "" == key "" {$n = ENVIRON["val"]} 1' "$DB/$table.data" > "$DB/$table.tmp" &&
        mv -- "$DB/$table.tmp" "$DB/$table.data"
    echo "Row updated"
}
sql_update_row() {
    echo "TODO: sql_update_row"
}

gui_update_row() {
    echo "TODO: gui_update_row"
}


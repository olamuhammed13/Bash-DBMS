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
sql_update_row() {      # UPDATE t SET name = Sara WHERE id = 2;
    local cmd=${1%;} pk
    local re='^[Uu][Pp][Dd][Aa][Tt][Ee] +([^ ]+) +[Ss][Ee][Tt] +([A-Za-z0-9_]+) *= *(.*[^ ]) +[Ww][Hh][Ee][Rr][Ee] +([A-Za-z0-9_]+) *= *(.*[^ ]) *$'
    if [[ -z $DB ]]; then echo "Connect to a database first"; return 1; fi
    if [[ ! $cmd =~ $re ]]; then echo "Syntax error"; return 1; fi
    local table=${BASH_REMATCH[1]} column=${BASH_REMATCH[2]} value=${BASH_REMATCH[3]}
    local where=${BASH_REMATCH[4]} key=${BASH_REMATCH[5]}
    value=${value#\'}; value=${value%\'}
    key=${key#\'}; key=${key%\'}
    pk=$(head -n1 "$DB/$table.meta" 2>/dev/null)
    if [[ -n $pk && $where != "${pk%%|*}" ]]; then echo "WHERE must use the primary key"; return 1; fi
    update_row <<< "$table"$'\n'"$key"$'\n'"$column"$'\n'"$value"
}
gui_update_row() {
    local table key column value result
    if [[ -z $DB ]]; then zenity --error --text="Connect to a database first"; return 1; fi
    table=$(zenity --entry --title="Update Row" --text="Table name:") || return
    key=$(zenity --entry --title="Update Row" --text="Primary key:") || return
    column=$(zenity --entry --title="Update Row" --text="Column name:") || return
    value=$(zenity --entry --title="Update Row" --text="New value:") || return
    result=$(update_row <<< "$table"$'\n'"$key"$'\n'"$column"$'\n'"$value")
    zenity --info --text="$result"
}

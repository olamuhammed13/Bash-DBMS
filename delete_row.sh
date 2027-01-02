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
sql_delete_row() {      # DELETE FROM t WHERE id = 1;
    local cmd=${1%;} pk
    local re='^[Dd][Ee][Ll][Ee][Tt][Ee] +[Ff][Rr][Oo][Mm] +([^ ]+) +[Ww][Hh][Ee][Rr][Ee] +([A-Za-z0-9_]+) *= *(.*[^ ]) *$'
    if [[ -z $DB ]]; then echo "Connect to a database first"; return 1; fi
    if [[ ! $cmd =~ $re ]]; then echo "Syntax error"; return 1; fi
    local table=${BASH_REMATCH[1]} column=${BASH_REMATCH[2]} key=${BASH_REMATCH[3]}
    key=${key#\'}; key=${key%\'}
    pk=$(head -n1 "$DB/$table.meta" 2>/dev/null)
    if [[ -n $pk && $column != "${pk%%|*}" ]]; then echo "WHERE must use the primary key"; return 1; fi
    delete_row <<< "$table"$'\n'"$key"
}
gui_delete_row() {
    local table key result
    if [[ -z $DB ]]; then zenity --error --text="Connect to a database first"; return 1; fi
    table=$(zenity --entry --title="Delete Row" --text="Table name:") || return
    key=$(zenity --entry --title="Delete Row" --text="Primary key:") || return
    result=$(delete_row <<< "$table"$'\n'"$key")
    zenity --info --text="$result"
}

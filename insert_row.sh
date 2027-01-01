add_row() {      # $1 = table , the rest = values
    local table=$1
    shift
    local values=("$@") meta="$DB/$table.meta" data="$DB/$table.data"
    local row="" col type i=0

    [[ -n $DB && -f $meta ]] || { echo "Table not found"; return 1; }

    while IFS='|' read -r col type
    do
        valid_value "${values[i]}" "$type" || { echo "Invalid value for $col"; return 1; }

        if [[ $i == 0 ]] && pk_exists "$table" "${values[i]}"
        then
            echo "Primary key already exists"
            return 1
        fi

        row+="${row:+|}${values[i]}"
        ((i++))
    done < "$meta"

    [[ $i == "$#" ]] || { echo "Wrong number of values"; return 1; }
    echo "$row" >> "$data"
    echo "Row inserted"
}

insert_row() {
    local table col type value values=()
    read -rp "Table name: " table
    [[ -f $DB/$table.meta ]] || { echo "Table not found"; return 1; }

    while IFS='|' read -r col type <&3
    do
        read -rp "$col ($type): " value
        values+=("$value")
    done 3< "$DB/$table.meta"

    add_row "$table" "${values[@]}"
}

sql_insert_row() {      # INSERT INTO st VALUES (1, 'Ali');
    local line=${1%;} table inside values
    [[ $line == *"("*")" ]] || { echo "Syntax error"; return 1; }

    read -r _ _ table _ <<< "$line"
    inside=${line#*(}
    inside=${inside%)}
    mapfile -t values < <(tr ',' '\n' <<< "$inside" | sed "s/^ *//; s/ *$//; s/^'//; s/'$//")

    add_row "$table" "${values[@]}"
}

gui_insert_row() {
    local table col type value values=()
    table=$(zenity --entry --text="Table name:") || return
    [[ -f $DB/$table.meta ]] || { zenity --error --text="Table not found"; return 1; }

    while IFS='|' read -r col type <&3
    do
        value=$(zenity --entry --text="$col ($type):") || return
        values+=("$value")
    done 3< "$DB/$table.meta"

    zenity --info --text="$(add_row "$table" "${values[@]}")"
}


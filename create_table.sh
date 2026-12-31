create_table() {
    read -r -p "Enter table name: " table
    if ! valid_name "$table"
    then
        echo "Invalid name"
        return 1
    fi
    if [[ -f $DB/$table.meta ]]
    then
        echo "Table already exists"
        return 1
    fi

    read -r -p "Number of columns: " count
    if ! [[ $count =~ ^[1-9][0-9]*$ ]]
    then
        echo "Invalid number"
        return 1
    fi

    meta=""
    names=" "
    i=1
    while [[ $i -le $count ]]
    do
        read -r -p "Column $i name: " col || return 1
        if ! valid_name "$col" || [[ $names == *" $col "* ]]
        then
            echo "Invalid or repeated name"
            continue
        fi

        read -r -p "Column $i type (int/string): " type || return 1
        if [[ $type != "int" && $type != "string" ]]
        then
            echo "Invalid type"
            continue
        fi

        meta+="$col|$type"$'\n'
        names+="$col "
        ((i++))
    done

    printf "%s" "$meta" > "$DB/$table.meta"
    touch "$DB/$table.data"
    echo "Table created"
}

sql_create_table() {
    echo "TODO: sql_create_table"
}

gui_create_table() {
    echo "TODO: gui_create_table"
}


connect_database() {
    read -rp "Database name: " name
    valid_name "$name" || return

    if [ -d "databases/$name" ]
    then
        DB="databases/$name"
        table_menu
    else
        echo "Database not found"
    fi
}

sql_connect_database() {      # USE name;
    if valid_name "$1" && [ -d "databases/$1" ]
    then
        DB="databases/$1"
        echo "Connected to $1"
    else
        echo "Database not found"
    fi
}

gui_connect_database() {
    name=$(zenity --entry --text="Database name:") || return

    if ! msg=$(valid_name "$name")
    then
        zenity --error --text="$msg"
        return
    fi

    if [ -d "databases/$name" ]
    then
        DB="databases/$name"
        gui_table_menu
    else
        zenity --error --text="Database not found"
    fi
}


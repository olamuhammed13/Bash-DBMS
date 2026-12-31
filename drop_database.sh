drop_database() {
    read -r -p "Enter database name: " name

    if ! valid_name "$name"
    then
        echo "Invalid name"
    elif [[ ! -d databases/$name ]]
    then
        echo "Database not found"
    else
        read -r -p "Are you sure? (y/n): " answer
        if [[ $answer == "y" ]]
        then
            rm -r "databases/$name" && echo "Database deleted"
        else
            echo "Cancelled"
        fi
    fi
}

sql_drop_database() {
    echo "TODO: sql_drop_database"
}

gui_drop_database() {
    echo "TODO: gui_drop_database"
}

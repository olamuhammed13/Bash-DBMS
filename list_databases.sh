list_databases() {
    result=$(ls databases)
    if [ -z "$result" ]
    then
        echo "No databases"
    else
        echo "$result"
    fi
}

sql_list_databases() {      # SHOW DATABASES;
    list_databases
}

gui_list_databases() {
    result=$(list_databases)
    zenity --info --title="Databases" --text="$result"
}


list_tables() {
    for f in "$DB"/*.meta
    do
        if [[ -f $f ]]
        then
            basename "$f" .meta
        else
            echo "No tables found"
        fi
    done
}

sql_list_tables() {
    echo "TODO: sql_list_tables"
}

gui_list_tables() {
    echo "TODO: gui_list_tables"
}



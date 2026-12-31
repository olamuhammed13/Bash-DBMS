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

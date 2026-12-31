create_database() {
    read -r -p "Enter database name: " name

    if ! valid_name "$name"
    then
        echo "Invalid name"
    elif [[ -d databases/$name ]]
    then
        echo "Database already exists"
    else
        mkdir -p "databases/$name" && echo "Database created"
    fi
}

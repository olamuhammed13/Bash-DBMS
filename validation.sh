valid_value() {
    if [[ $2 == "int" ]]
    then
        [[ $1 =~ ^-?[0-9]+$ ]]
    elif [[ $2 == "string" ]]
    then
        [[ $1 != "" && $1 != *"|"* ]]
    else
        return 1
    fi
}


valid_name() {
    if [[ $1 =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]
    then
        return 0
    else
        echo "Invalid name"
        return 1
    fi
}

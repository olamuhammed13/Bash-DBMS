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

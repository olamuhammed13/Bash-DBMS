
#!/bin/bash

# Run a DDL SQL command, e.g. sql_ddl "SHOW TABLES;"
sql_ddl() {
    # Remove the ; at the end
    local cmd=${1%;}

    # Split the command: first word, second word, and the rest
    local w1 w2 rest
    read -r w1 w2 rest <<< "$cmd"

    # ^^ makes the keywords uppercase, so case does not matter
    case "${w1^^} ${w2^^}" in
        "CREATE DATABASE")
            create_database <<< "$rest" ;;

        "DROP DATABASE")
            # "y" answers the confirmation question
            drop_database <<< "$rest"$'\ny' ;;

        "SHOW TABLES")
            if [[ -z $DB ]]; then echo "Connect to a database first"; return 1; fi
            list_tables ;;

        "CREATE TABLE")
            if [[ -z $DB ]]; then echo "Connect to a database first"; return 1; fi

            # Table name is the text before (
            local table=${rest%%(*}
            table=${table// /}

            # Columns are the text between ( and )
            local cols=${rest#*(}
            cols=${cols%)*}

            # Put every word on its own line
            local words
            words=$(echo "$cols" | tr ', ' '\n\n' | grep -v '^$')

            # Each column has 2 words: name and type
            local total
            total=$(echo "$words" | wc -l)
            if (( total % 2 != 0 )); then echo "Syntax error"; return 1; fi

            # Send the answers to create_table
            create_table <<< "$table"$'\n'"$((total / 2))"$'\n'"$words" ;;

        *)
            echo "Unknown command" ;;
    esac
}


cd "$(dirname "$0")" || exit 1
mkdir -p databases
for f in ./*.sh; do
    case $f in ./main.sh|./sql.sh|./gui.sh) continue ;; esac
    source "$f"
done
sql_loop

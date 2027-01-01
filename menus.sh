main_menu() {
    local choice
    while true; do
        echo
        echo "===== Main Menu ====="
        echo "1) Create Database"
        echo "2) List Databases"
        echo "3) Connect to Database"
        echo "4) Drop Database"
        echo "5) Exit"
        read -r -p "Choose: " choice || break
        case $choice in
            1) create_database ;;
            2) list_databases ;;
            3) connect_database ;;
            4) drop_database ;;
            5) break ;;
            *) echo "Invalid choice" ;;
        esac
    done
}

table_menu() {
    local choice
    while true; do
        echo
        echo "===== Table Menu ====="
        echo "1) Create Table"
        echo "2) List Tables"
        echo "3) Drop Table"
        echo "4) Insert Row"
        echo "5) Select Rows"
        echo "6) Delete Row"
        echo "7) Update Row"
        echo "8) Back"
        read -r -p "Choose: " choice || break
        case $choice in
            1) create_table ;;
            2) list_tables ;;
            3) drop_table ;;
            4) insert_row ;;
            5) select_rows ;;
            6) delete_row ;;
            7) update_row ;;
            8) break ;;
            *) echo "Invalid choice" ;;
        esac
    done
}

sql_loop() {
    echo "TODO: sql_loop"
}

gui_main_menu() {
    echo "TODO: gui_main_menu"
}

gui_table_menu() {
    echo "TODO: gui_table_menu"
}


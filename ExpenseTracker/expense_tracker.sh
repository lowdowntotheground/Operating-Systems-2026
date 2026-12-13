#!/bin/bash
# Trey O'Donnell

source functions.sh

while true
do
    echo ""
    echo "===== EXPENSE TRACKER ====="
    echo "1. Add an expense"
    echo "2. View expenses"
    echo "3. Calculate total"
    echo "4. Delete an expense"
    echo "5. Exit"

    read -p "Choose an option: " choice

    if [[ "$choice" == "1" ]]; then
        addExpense

    elif [[ "$choice" == "2" ]]; then
        cat Expenses.txt

    elif [[ "$choice" == "3" ]]; then
        bash calculate.sh

    elif [[ "$choice" == "4" ]]; then
        deleteExpense

    elif [[ "$choice" == "5" ]]; then
        echo "Thank you for using Expense Tracker!"
        exit 0

    else
        echo "Invalid option. Please try again."
    fi
done

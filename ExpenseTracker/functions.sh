# Trey O'Donnell

addExpense(){

read -p "Enter an expense name: " expenseName

read -p "Enter expense price: " expensePrice

if [[ $expensePrice =~ ^[0-9]+([.][0-9]{1,2})?$ ]] && (( $(echo "$expensePrice > 0" | bc -l) )); then
# =~ means "does text match the following?"
# ^ means "starts of input"
# [0-9] means "any digit from 0-9" duh
# + means "we want one or more digits [0-9]"
# {1,2} means "previous pattern can occur once, but no more than twice. In this case, it means 1 or 2 digits. No more.
# ? means "The entire group before ? is optional. In this case, the decimals are optional.
# $ means "end of input"

echo "$expenseName:$expensePrice" >> Expenses.txt

echo "Expense added successfully!"

else
echo "Invalid price. Please enter a positive price."

fi

}

deleteExpense(){
	echo ""
	echo "==== YOUR EXPENSES ===="

	if [[ ! -s Expenses.txt ]]; then
	echo "No expenses yet, go spend some money! - Trey"
	return
fi

nl -w2 -s". " Expenses.txt

read -p "Enter the expense number to delete: " number

if [[ ! "$number" =~ ^[0-9]+$ ]] || (( number < 1 )) || (( number > $(wc -l < Expenses.txt) )); then
echo "Invalid expense number."
return

fi

sed -i "${number}d" Expenses.txt

echo "Expense deleted successfully!"
}

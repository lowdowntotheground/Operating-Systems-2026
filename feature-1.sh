#Feature1 Calculating expense of each item
#this feature1 is pre-approved
#!/bin/bash
total=0
echo "Welcome to Expense Tracker!"
read -p "How many items are you buying? " amount
expenses.txt
for ((i=1; i<=amount; i++))
do
echo "Enter item name:"
read name
echo "Enter item price:"
read price

tax=$((price * 13 / 100))

item_total=$((price + tax))

total=$((total + item_total))

echo "$name - Price: $price - Tax: $tax - Total: $item_total" >> expenses.txt
Done

echo "$total" > total.txt
bash feature2.sh

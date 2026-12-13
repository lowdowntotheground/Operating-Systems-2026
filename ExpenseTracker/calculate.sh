#!/bin/bash
# Joel Bromfield
# Trey O'Donnell

total=0

# Read each expense from the existing file
	while IFS=: read -r name price
# IFS=: means "tell Bash to seperate the name and price at the colon"

do
    tax=$(echo "scale=2; ($price * 13 / 100 + 0.005)/1" | bc )
    item_total=$(echo "scale=2; $price + $tax" | bc )

#bc -l calculates math equations since bash sucks at calculating decimals

    total=$(echo "scale=2; $total + $item_total" | bc )

# late addition -> i added scale=2 so it would round up the decimals on the total

    echo "$name - Price: $price - Tax: $tax - Total: $item_total"

done < Expenses.txt

echo "$total" > total.txt

bash display.sh

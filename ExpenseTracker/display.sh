#Feature2 Display items and cost
#!/bin/bash
# Joel Bromfield
# Trey O'Donnell

echo ""
echo "===== YOUR EXPENSES ====="

cat Expenses.txt

echo ""
echo "===== FINAL TOTAL ====="

read total < total.txt

echo "Your total including tax is: $total"

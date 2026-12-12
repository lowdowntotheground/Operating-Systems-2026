#Feature2 Display items and cost
#!/bin/bash

echo ""
echo "===== YOUR EXPENSES ====="

cat expenses.txt

echo ""
echo "===== FINAL TOTAL ====="
read total < total.txt
echo "Your total including tax is: $total"

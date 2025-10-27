# Generated DataFrame after filtering
import pandas as pd

# Filtered DataFrame (Age > 28)
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 5: 'Frank', 6: 'Grace'}, 'Age': {1: 30, 2: 35, 5: 40, 6: 33}, 'City': {1: 'London', 2: 'Paris', 5: 'Berlin', 6: 'Madrid'}, 'Salary': {1: 60000, 2: 70000, 5: 80000, 6: 65000}}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame saved in this file:")
print(filtered_df)

# This file contains the filtered DataFrame
import pandas as pd

# Filtered DataFrame (Age > 28)
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 4: 'Eve', 6: 'Grace', 7: 'Henry'}, 'Age': {1: 30, 2: 35, 4: 32, 6: 31, 7: 29}, 'City': {1: 'London', 2: 'Paris', 4: 'Sydney', 6: 'Madrid', 7: 'Rome'}, 'Salary': {1: 60000, 2: 70000, 4: 65000, 6: 68000, 7: 58000}}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from file:")
print(filtered_df)

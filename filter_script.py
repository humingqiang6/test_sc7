import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 52000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: select people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create the content for the new Python file
file_content = f'''# Generated DataFrame after filtering
import pandas as pd

# Filtered DataFrame (Age > 28)
filtered_data = {filtered_df.to_dict()}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame saved in this file:")
print(filtered_df)
'''

# Generate random filename and save the filtered DataFrame
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"\nFiltered DataFrame has been saved to {random_filename}")
import sqlite3

# Connect to SQLite database (creates it if it doesn't exist)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create a table
cursor.execute('''CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    age INTEGER
)''')

# Commit the changes and close the connection
conn.commit()
conn.close()

print('Table created successfully')

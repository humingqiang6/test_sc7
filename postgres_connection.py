import psycopg2
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def postgres_connection_script():
    """Return the PostgreSQL connection script content"""
    script_content = '''import psycopg2
from psycopg2 import Error

try:
    # Connect to an existing database
    connection = psycopg2.connect(
        user="your_username",
        password="your_password",
        host="localhost",  # or your host address
        port="5432",       # default PostgreSQL port
        database="your_database"
    )

    # Create a cursor to perform database operations
    cursor = connection.cursor()
    
    # Print PostgreSQL Connection Properties
    print("PostgreSQL Connection Properties:")
    print(connection.get_dsn_parameters(), "\\n")

    # Execute a query
    cursor.execute("SELECT version();")

    # Fetch result
    record = cursor.fetchone()
    print("You are connected to - ", record, "\\n")

except (Exception, Error) as error:
    print("Error while connecting to PostgreSQL:", error)

finally:
    # Closing database connection.
    if connection:
        cursor.close()
        connection.close()
        print("PostgreSQL connection is closed")
'''
    return script_content

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    full_path = f"/workspace/{random_filename}"
    
    # Get the PostgreSQL connection script content
    script_content = postgres_connection_script()
    
    # Write the script to the randomly named file
    with open(full_path, 'w') as file:
        file.write(script_content)
    
    print(f"PostgreSQL connection script saved to: {full_path}")

if __name__ == "__main__":
    main()
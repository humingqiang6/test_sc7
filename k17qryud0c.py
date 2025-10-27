import psycopg2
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
    print(connection.get_dsn_parameters(), "\n")

    # Execute a query
    cursor.execute("SELECT version();")

    # Fetch result
    record = cursor.fetchone()
    print("You are connected to - ", record, "\n")

except (Exception, Error) as error:
    print("Error while connecting to PostgreSQL:", error)

finally:
    # Closing database connection.
    if connection:
        cursor.close()
        connection.close()
        print("PostgreSQL connection is closed")

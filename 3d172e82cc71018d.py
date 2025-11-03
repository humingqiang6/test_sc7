import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnection:
    """
    A class to handle PostgreSQL database connections using psycopg2
    """
    
    def __init__(self, host: str = None, database: str = None, user: str = None, 
                 password: str = None, port: int = 5432):
        """
        Initialize the PostgreSQL connection parameters
        
        Args:
            host: Database host address
            database: Name of the database
            user: Database user
            password: Password for the user
            port: Port number (default 5432)
        """
        # Use environment variables if parameters aren't provided
        self.host = host or os.getenv('DB_HOST', 'localhost')
        self.database = database or os.getenv('DB_NAME', 'postgres')
        self.user = user or os.getenv('DB_USER', 'postgres')
        self.password = password or os.getenv('DB_PASSWORD', '')
        self.port = port
        
        self.connection = None
        self.cursor = None
    
    def connect(self) -> bool:
        """
        Establish connection to the PostgreSQL database
        
        Returns:
            bool: True if connection successful, False otherwise
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password,
                port=self.port
            )
            self.cursor = self.connection.cursor()
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
    
    def execute_query(self, query: str, params: Optional[tuple] = None):
        """
        Execute a SELECT query
        
        Args:
            query: SQL query to execute
            params: Optional parameters for the query
            
        Returns:
            List of tuples containing query results
        """
        try:
            self.cursor.execute(query, params)
            return self.cursor.fetchall()
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_command(self, command: str, params: Optional[tuple] = None) -> bool:
        """
        Execute an INSERT, UPDATE, or DELETE command
        
        Args:
            command: SQL command to execute
            params: Optional parameters for the command
            
        Returns:
            bool: True if command executed successfully, False otherwise
        """
        try:
            self.cursor.execute(command, params)
            self.connection.commit()
            return True
        except psycopg2.Error as e:
            print(f"Error executing command: {e}")
            self.connection.rollback()
            return False
    
    def close_connection(self):
        """
        Close the database connection and cursor
        """
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
        print("PostgreSQL connection closed")


def main():
    """
    Example usage of the PostgreSQLConnection class
    """
    # Create connection instance
    db = PostgreSQLConnection(
        host='localhost',
        database='testdb',
        user='postgres',
        password='password'
    )
    
    # Connect to the database
    if db.connect():
        # Example: Create a table
        create_table_query = """
        CREATE TABLE IF NOT EXISTS users (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(100) UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """
        if db.execute_command(create_table_query):
            print("Table created successfully or already exists")
        
        # Example: Insert a record
        insert_query = "INSERT INTO users (name, email) VALUES (%s, %s);"
        if db.execute_command(insert_query, ("John Doe", "john@example.com")):
            print("Record inserted successfully")
        
        # Example: Query records
        select_query = "SELECT * FROM users;"
        results = db.execute_query(select_query)
        if results:
            print("Users in database:")
            for row in results:
                print(f"ID: {row[0]}, Name: {row[1]}, Email: {row[2]}, Created: {row[3]}")
    
    # Close the connection
    db.close_connection()


if __name__ == "__main__":
    main()
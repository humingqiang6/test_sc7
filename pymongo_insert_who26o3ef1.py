#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert into MongoDB"""
    doc = {
        "name": "John Doe",
        "age": random.randint(18, 80),
        "email": f"user_{''.join(random.choices(string.ascii_lowercase, k=6))}@example.com",
        "city": random.choice(["New York", "Los Angeles", "Chicago", "Houston", "Phoenix"]),
        "timestamp": "2023-01-01T00:00:00Z"
    }
    return doc

def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create or connect to a database
        db = client['test_database']
        
        # Create or connect to a collection
        collection = db['test_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")
        print("Make sure MongoDB is running on your system")

if __name__ == "__main__":
    main()
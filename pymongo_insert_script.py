#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name."""
    return 'collection_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['sample_database']
        
        # Generate a random collection name
        collection_name = generate_random_collection_name()
        collection = db[collection_name]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted successfully!")
        print(f"Document ID: {result.inserted_id}")
        print(f"Database: sample_database")
        print(f"Collection: {collection_name}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()
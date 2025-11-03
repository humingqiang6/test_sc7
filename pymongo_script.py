import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Document to insert
        document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    
    # Generate a random filename and save this script under that name
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
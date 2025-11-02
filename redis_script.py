import redis
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def set_redis_key():
    """Connect to Redis and set a key-value pair"""
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "my_key"
        value = "my_value"
        r.set(key, value)
        
        print(f"Successfully set key '{key}' with value '{value}' in Redis")
        
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
        return True
    except Exception as e:
        print(f"Error connecting to Redis: {e}")
        return False

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create a simple Redis script content
    script_content = '''import redis

def set_redis_key():
    """Connect to Redis and set a key-value pair"""
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "example_key"
        value = "example_value"
        r.set(key, value)
        
        print(f"Successfully set key '{key}' with value '{value}' in Redis")
        
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
    except Exception as e:
        print(f"Error connecting to Redis: {e}")

if __name__ == "__main__":
    set_redis_key()
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Redis script saved to: {random_filename}")
    
    # Now run the function to set the Redis key
    set_redis_key()
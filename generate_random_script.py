#!/usr/bin/env python3
"""
Script to save a REST API calling script to a randomly named .py file
"""
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_api_script_content():
    """Return the content for the API calling script"""
    return '''#!/usr/bin/env python3
"""
Python script to call a REST API using the Requests library
"""
import requests
import json
import random
import string

def call_rest_api():
    """Function to call a REST API and display the response"""
    # Using a public API for demonstration (JSONPlaceholder)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response status code:", response.status_code)
            
            # Parse the JSON response
            data = response.json()
            print("Response data:")
            print(json.dumps(data, indent=2))
            
            # Save the response to a file
            filename = "api_response_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"
            with open(filename, 'w') as f:
                json.dump(data, f, indent=2)
            print(f"Response saved to {filename}")
            
        else:
            print(f"API call failed with status code: {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    call_rest_api()
'''

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the API script content
    api_script_content = create_api_script_content()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(api_script_content)
    
    print(f"API script saved to: {random_filename}")

if __name__ == "__main__":
    main()
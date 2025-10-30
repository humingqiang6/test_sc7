import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            # Save the response to a file
            random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'
            with open(random_filename, 'w') as f:
                json.dump(data, f, indent=2)
            
            print(f"Response saved to {random_filename}")
            
        else:
            print(f"Error: Received status code {response.status_code}")
    
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")

if __name__ == "__main__":
    call_rest_api()
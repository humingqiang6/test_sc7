import random
import string
import os

def create_random_script():
    # Read the template script
    with open('/workspace/api_script_template.py', 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the script content to the random filename
    with open(random_filepath, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    create_random_script()
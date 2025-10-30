import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test code as a string"""
    selenium_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Verify we're on the Google page by checking the title
    assert "Google" in driver.title
    print("Successfully opened Google!")
    
    # Optional: Perform a simple action like finding the search box
    search_box = driver.find_element(By.NAME, "q")
    print(f"Found search box: {search_box.tag_name}")
    
finally:
    # Close the browser
    driver.quit()
'''
    return selenium_code

# Generate the random filename
random_filename = generate_random_filename()

# Create the Selenium test content
test_content = create_selenium_test()

# Write the test to the randomly named file
with open(random_filename, 'w') as f:
    f.write(test_content)

print(f"Selenium test saved to: {random_filename}")

# Execute the test to verify it works
exec(test_content)
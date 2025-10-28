import random
import string
import os

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    # Create the test script content
    test_content = '''from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

# Set up Chrome options (headless mode for server environments)
chrome_options = Options()
chrome_options.add_argument("--headless")
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")

# Initialize the driver
try:
    driver = webdriver.Chrome(options=chrome_options)
    
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to ensure page loads
    time.sleep(2)
    
    # Verify we're on the Google page
    assert "Google" in driver.title
    
    print("Test passed: Successfully opened Google!")
    
except Exception as e:
    print(f"Error: {e}")
    
finally:
    # Close the browser
    try:
        driver.quit()
    except:
        pass
'''
    
    # Generate random filename
    random_filename = create_random_filename()
    
    # Save the test content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_content)
    
    print(f"Selenium test saved to: {random_filename}")
    print(f"File content:")
    print(test_content)

if __name__ == "__main__":
    create_selenium_test()
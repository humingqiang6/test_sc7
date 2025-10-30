import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test content"""
    test_content = '''from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def test_open_google():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page title contains 'Google'
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title")
        
        # Wait a bit to see the page
        time.sleep(2)
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''
    return test_content

# Generate random filename
random_filename = generate_random_filename()

# Create the test content
test_content = create_selenium_test()

# Write the test to the randomly named file
with open(random_filename, 'w') as f:
    f.write(test_content)

print(f"Selenium test saved to: {random_filename}")
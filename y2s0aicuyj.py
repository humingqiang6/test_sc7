from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import time

# Initialize the Chrome driver with webdriver manager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)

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

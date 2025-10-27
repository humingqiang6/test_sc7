#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"Error parsing page: {e}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    """
    results = {}
    for url in urls:
        title = scrape_page_title(url)
        results[url] = title
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    return results

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    results = scrape_multiple_pages(urls)
    
    # Generate random filename and save results
    random_filename = generate_random_filename()
    print(f"\nSaving this script to: {random_filename}")
    
    # Read this script's content and write to the random filename
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    with open(random_filename, 'w') as output_file:
        output_file.write(script_content)
    
    print(f"Script saved successfully as {random_filename}")
#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Send a GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        titles[url] = title
    return titles

def generate_random_filename():
    """
    Generate a random filename with .py extension.
    
    Returns:
        str: Random filename
    """
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Example usage
    example_urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/json"   # This might not have a title
    ]
    
    print("Scraping page titles...")
    results = scrape_multiple_pages(example_urls)
    
    for url, title in results.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nRandom filename generated: {random_filename}")
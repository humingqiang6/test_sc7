#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time


def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Return the text content of the title tag, stripped of extra whitespace
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): A list of URLs to scrape
        
    Returns:
        dict: A dictionary mapping URLs to their titles
    """
    results = {}
    
    for i, url in enumerate(urls, 1):
        print(f"Scraping {i}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
        
        # Be respectful and don't overwhelm the server
        time.sleep(1)
        
    return results


if __name__ == "__main__":
    # Example usage
    print("Web Page Title Scraper")
    print("=" * 30)
    
    # Default example URLs
    example_urls = [
        "https://httpbin.org/html",  # A test page with HTML
        "https://example.com",       # A simple example page
        "https://httpbin.org/json"   # A JSON endpoint (might not have a title)
    ]
    
    if len(sys.argv) > 1:
        # Use command line arguments as URLs
        urls_to_scrape = sys.argv[1:]
    else:
        # Use example URLs
        print("No URLs provided, using example URLs...")
        urls_to_scrape = example_urls
    
    # Scrape the titles
    results = scrape_multiple_pages(urls_to_scrape)
    
    # Print summary
    print("\nSummary:")
    print("=" * 30)
    for url, title in results.items():
        print(f"{url}: {title}")
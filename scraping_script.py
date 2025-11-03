#!/usr/bin/env python3
"""
Web scraping script to extract page titles from URLs
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add headers to avoid being blocked by some websites
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            results.append((url, title))
            print(f"Scraped: {title} from {url}")
            
        except requests.exceptions.RequestException as e:
            print(f"Error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Unexpected error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
    
    return results

def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: Random filename with .py extension
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"scraped_titles_{random_part}.py"

def main():
    # Example URLs to scrape - you can modify this list
    urls = [
        "https://httpbin.org/html",  # Test site with HTML
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # Test site with JSON
    ]
    
    print("Starting web scraping...")
    results = scrape_page_titles(urls)
    
    print("\nScraping completed. Results:")
    for url, title in results:
        print(f"  {url} -> {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nSaving results to: {random_filename}")
    
    # Write the results to a file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write('# Web scraping results\n')
        f.write('scraped_data = [\n')
        for url, title in results:
            f.write(f'    ("{url}", "{title}"),\n')
        f.write(']\n')
        
    print(f"Results saved to {random_filename}")

if __name__ == "__main__":
    main()
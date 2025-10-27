#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape
    
    Returns:
        list: List of tuples containing (URL, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            results.append((url, title))
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results


def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    
    Args:
        extension (str): File extension to use
    
    Returns:
        str: Random filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_name}{extension}"


def main():
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.github.com",
        "https://www.stackoverflow.com"
    ]
    
    print("Scraping page titles...")
    results = scrape_page_titles(urls)
    
    print("\nResults:")
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}\n")
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    print(f"Saving results to {random_filename}")
    
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("# Web scraping results\n\n")
        f.write("scraping_results = [\n")
        for url, title in results:
            f.write(f"    {{'url': '{url}', 'title': '{title}'}},\n")
        f.write("]\n\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    for result in scraping_results:\n")
        f.write("        print(f\"URL: {result['url']}\")\n")
        f.write("        print(f\"Title: {result['title']}\\n\")\n")
    
    print("Done!")


if __name__ == "__main__":
    main()
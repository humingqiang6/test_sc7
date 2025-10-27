import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Title for {url}: {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def save_titles_to_file(titles, filename):
    """
    Save the scraped titles to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\n")
            f.write(f"Title: {item['title']}\n")
            f.write("-" * 50 + "\n")

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
        'https://httpbin.org/json'   # This might not have a title
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    # Generate a random filename for the output
    random_filename = generate_random_filename(".txt")
    save_titles_to_file(titles, random_filename)
    print(f"Results saved to {random_filename}")
    
    # Now create a new version of this script with a random name
    script_content = '''import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Title for {url}: {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def save_titles_to_file(titles, filename):
    """
    Save the scraped titles to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\n")
            f.write(f"Title: {item['title']}\n")
            f.write("-" * 50 + "\\n")

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

if __name__ == "__main__":
    # You can change these URLs to whatever you want to scrape
    urls = [
        'https://example.com',
        'https://httpbin.org/html',
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    # Generate a random filename for the output
    random_filename = generate_random_filename(".txt")
    save_titles_to_file(titles, random_filename)
    print(f"Results saved to {random_filename}")
'''
    
    # Generate a random name for the script itself
    random_script_name = generate_random_filename(".py")
    with open(random_script_name, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"New script saved as {random_script_name}")
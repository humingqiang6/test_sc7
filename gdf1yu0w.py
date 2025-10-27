# Web scraping results

scraping_results = [
    {'url': 'https://www.python.org', 'title': 'Welcome to Python.org'},
    {'url': 'https://www.github.com', 'title': 'GitHub · Build and ship software on a single, collaborative platform · GitHub'},
    {'url': 'https://www.stackoverflow.com', 'title': 'Error: 403 Client Error: Forbidden for url: https://stackoverflow.com/'},
]

if __name__ == '__main__':
    for result in scraping_results:
        print(f"URL: {result['url']}")
        print(f"Title: {result['title']}\n")

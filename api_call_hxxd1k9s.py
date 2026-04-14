#!/usr/bin/env python3
"""
A Python script using Requests to call a REST API.
This example calls the JSONPlaceholder API to fetch posts.
"""

import requests


def fetch_posts():
    """Fetch posts from JSONPlaceholder API."""
    url = "https://jsonplaceholder.typicode.com/posts"
    
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        posts = response.json()
        
        # Print first 5 posts as example
        print(f"Successfully fetched {len(posts)} posts")
        print("\nFirst 5 posts:")
        for post in posts[:5]:
            print(f"  ID: {post['id']}, Title: {post['title']}")
            
        return posts
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data: {e}")
        return None


if __name__ == "__main__":
    fetch_posts()

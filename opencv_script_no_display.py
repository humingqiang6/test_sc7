import cv2
import numpy as np
import random
import string
import os

def load_and_process_image(image_path):
    """
    Load an image using OpenCV, process it, and save the script with a random name.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Instead of displaying, we'll just print some information about the image
    print("Image information:")
    print(f"  - Shape: {img.shape}")
    print(f"  - Data type: {img.dtype}")
    print(f"  - Size: {img.size} pixels")
    
    # Generate a random filename for the script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Get the content of the current script
    current_script_path = os.path.abspath(__file__)
    with open(current_script_path, 'r') as f:
        script_content = f.read()
    
    # Save this script with the random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    print(f"Random filename: {random_filename}")

if __name__ == "__main__":
    # Path to the sample image
    image_path = "/workspace/sample_image.jpg"
    load_and_process_image(image_path)
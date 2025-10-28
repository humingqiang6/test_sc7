import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save the script with a random name.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for the script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Save this script with the random name
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # Path to the sample image
    image_path = "/workspace/sample_image.jpg"
    load_and_display_image(image_path)
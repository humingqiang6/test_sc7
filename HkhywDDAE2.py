import cv2
import numpy as np
import random
import string
import os

def load_display_save_image(image_path):
    """
    Load an image, display it (if possible), and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Try to display the image if a display is available
    try:
        cv2.imshow('Loaded Image', img)
        cv2.waitKey(1)  # Small wait to allow GUI to process
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image (likely running in headless environment): {e}")
    finally:
        cv2.destroyAllWindows()  # Close any windows if they were opened
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved successfully as {output_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    # Example usage - you'll need to provide the path to your image
    import sys
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        image_path = "sample_image.jpg"  # Default image path
    
    load_display_save_image(image_path)

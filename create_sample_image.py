import numpy as np
from PIL import Image

# Create a sample image
width, height = 400, 300
image_array = np.zeros((height, width, 3), dtype=np.uint8)

# Fill with a green background
image_array[:, :] = [76, 175, 80]  # Green color (BGR format)

# Draw a yellow circle
center_x, center_y = 200, 150
radius = 50
for y in range(height):
    for x in range(width):
        if (x - center_x)**2 + (y - center_y)**2 <= radius**2:
            image_array[y, x] = [0, 255, 255]  # Yellow color (BGR format)

# Create PIL image and save
pil_image = Image.fromarray(image_array)
pil_image.save('/workspace/sample_image.jpg')

print("Sample image created successfully!")
import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
x = np.random.normal(loc=5, scale=2, size=100)
y = np.random.normal(loc=3, scale=1.5, size=100)

# Create a random filename
random_name = 'scatter_plot_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.png'

# Create the scatter plot
plt.figure(figsize=(10, 6))
plt.scatter(x, y, alpha=0.6, color='blue')

# Add a trend line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), color='red', linewidth=2)

# Add labels and title
plt.xlabel('X Values')
plt.ylabel('Y Values')
plt.title('Scatter Plot')
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(random_name, dpi=300, bbox_inches='tight')
plt.show()

print(f"Scatter plot saved as: {random_name}")
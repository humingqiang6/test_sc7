# R script to create a scatter plot and save with a random filename

# Generate random data
set.seed(sample(1:1000, 1))  # Set a random seed for variability
x <- rnorm(100, mean = 5, sd = 2)
y <- rnorm(100, mean = 3, sd = 1.5)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # size of points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Save the plot with the random filename
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # size of points
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")
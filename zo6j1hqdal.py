import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Build a simple linear regression model
def build_linear_regression_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), activation='linear')
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Generate training data
X_train, y_train = generate_data(200)
X_test, y_test = generate_data(50)

# Build the model
model = build_linear_regression_model()

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=50,
    batch_size=32,
    validation_data=(X_test, y_test),
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss}")
print(f"Test MAE: {test_mae}")

# Make predictions
sample_prediction = model.predict(X_test[:5])
print(f"\nSample Predictions vs Actual Values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.3f}, Predicted: {sample_prediction[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

# Save the model
model_name = 'linear_regression_model.h5'
model.save(model_name)
print(f"\nModel saved as {model_name}")
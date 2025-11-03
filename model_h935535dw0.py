import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with an Input layer and one dense layer
model = keras.Sequential([
    layers.Input(shape=(784,)),  # Input layer
    layers.Dense(10, activation='relu')  # Dense layer
])

print("Keras model with one dense layer created successfully!")

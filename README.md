# Order Service Thrift Implementation

This project implements a Thrift service for handling orders. The service provides functionality for creating, retrieving, updating, and deleting orders.

## Files

- `order_service.thrift`: The Thrift interface definition file
- `gen-py/`: Generated Python code from the Thrift definition
- `order_service_impl.py`: Server implementation of the order service
- `order_client_example.py`: Client example demonstrating how to use the service

## How to Run

1. Start the server:
   ```bash
   python order_service_impl.py
   ```

2. In another terminal, run the client example:
   ```bash
   python order_client_example.py
   ```

## Features

The service provides the following functionality:

- `createOrder`: Create a new order with validation
- `getOrder`: Retrieve an order by ID
- `updateOrder`: Update an existing order
- `deleteOrder`: Delete an order by ID
- `getOrdersByCustomer`: Get all orders for a specific customer
- `updateOrderStatus`: Update the status of an order

## Structure

The service defines two main data structures:

- `OrderItem`: Represents an item in an order (product ID, name, quantity, price)
- `Order`: Represents an order (ID, customer info, items, total amount, status, creation time)

The service also defines two exceptions:

- `OrderNotFoundException`: Thrown when an order is not found
- `InvalidOrderException`: Thrown when an order is invalid
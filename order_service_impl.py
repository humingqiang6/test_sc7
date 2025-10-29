#!/usr/bin/env python

import sys
import random
import time
sys.path.append('gen-py')

from order_service import OrderService
from order_service.ttypes import *

from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer


class OrderServiceHandler:
    def __init__(self):
        self.orders = {}  # In-memory storage for orders
        self.next_order_id = 1

    def createOrder(self, order):
        # Validate order
        if not order.customerName or not order.customerEmail:
            raise InvalidOrderException(message="Customer name and email are required")
        
        if not order.items or len(order.items) == 0:
            raise InvalidOrderException(message="Order must contain at least one item")
        
        # Calculate total amount
        total = 0.0
        for item in order.items:
            total += item.price * item.quantity
        order.totalAmount = total
        
        # Set order ID and status
        order.orderId = self.next_order_id
        order.status = "PENDING"
        order.createdAt = int(time.time())
        
        # Save order
        self.orders[order.orderId] = order
        order_id = self.next_order_id
        self.next_order_id += 1
        
        print(f"Created order {order_id} for customer {order.customerEmail}")
        return order_id

    def getOrder(self, orderId):
        if orderId not in self.orders:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        
        return self.orders[orderId]

    def updateOrder(self, order):
        if order.orderId not in self.orders:
            raise OrderNotFoundException(message=f"Order with ID {order.orderId} not found")
        
        # Validate order
        if not order.customerName or not order.customerEmail:
            raise InvalidOrderException(message="Customer name and email are required")
        
        if not order.items or len(order.items) == 0:
            raise InvalidOrderException(message="Order must contain at least one item")
        
        # Calculate total amount
        total = 0.0
        for item in order.items:
            total += item.price * item.quantity
        order.totalAmount = total
        
        # Update the order
        self.orders[order.orderId] = order
        
        print(f"Updated order {order.orderId}")

    def deleteOrder(self, orderId):
        if orderId not in self.orders:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        
        del self.orders[orderId]
        print(f"Deleted order {orderId}")

    def getOrdersByCustomer(self, customerEmail):
        customer_orders = []
        for order in self.orders.values():
            if order.customerEmail == customerEmail:
                customer_orders.append(order)
        return customer_orders

    def updateOrderStatus(self, orderId, status):
        if orderId not in self.orders:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        
        valid_statuses = ["PENDING", "PROCESSING", "SHIPPED", "DELIVERED", "CANCELLED"]
        if status not in valid_statuses:
            raise InvalidOrderException(message=f"Invalid status: {status}")
        
        self.orders[orderId].status = status
        print(f"Updated order {orderId} status to {status}")


if __name__ == "__main__":
    handler = OrderServiceHandler()
    processor = OrderService.Processor(handler)
    transport = TSocket.TServerSocket(host="127.0.0.1", port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)

    print("Starting order service server on port 9090...")
    server.serve()
    print("Server has stopped")
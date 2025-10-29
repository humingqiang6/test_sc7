#!/usr/bin/env python

import sys
sys.path.append('gen-py')

from order_service import OrderService
from order_service.ttypes import *

from thrift import Thrift
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol


def test_order_service():
    # Make socket
    transport = TSocket.TSocket('localhost', 9090)

    # Buffering is critical. Raw sockets are very slow
    transport = TTransport.TBufferedTransport(transport)

    # Wrap in a protocol
    protocol = TBinaryProtocol.TBinaryProtocol(transport)

    # Create a client to use the protocol encoder
    client = OrderService.Client(protocol)

    # Connect!
    transport.open()

    try:
        # Create an order
        item1 = OrderItem(productId=1, productName="Laptop", quantity=1, price=999.99)
        item2 = OrderItem(productId=2, productName="Mouse", quantity=2, price=25.50)
        
        order = Order(
            customerName="John Doe",
            customerEmail="john.doe@example.com",
            items=[item1, item2]
        )
        
        print("Creating order...")
        order_id = client.createOrder(order)
        print(f"Created order with ID: {order_id}")
        
        # Get the order
        print(f"\nGetting order {order_id}...")
        retrieved_order = client.getOrder(order_id)
        print(f"Retrieved order: ID={retrieved_order.orderId}, Customer={retrieved_order.customerName}, Total={retrieved_order.totalAmount}, Status={retrieved_order.status}")
        
        # Update order status
        print(f"\nUpdating order {order_id} status to PROCESSING...")
        client.updateOrderStatus(order_id, "PROCESSING")
        
        # Get the updated order
        print(f"\nGetting updated order {order_id}...")
        updated_order = client.getOrder(order_id)
        print(f"Updated order status: {updated_order.status}")
        
        # Get orders by customer
        print(f"\nGetting all orders for customer john.doe@example.com...")
        customer_orders = client.getOrdersByCustomer("john.doe@example.com")
        print(f"Found {len(customer_orders)} orders for this customer")
        
    except InvalidOrderException as e:
        print(f"Invalid order error: {e.message}")
    except OrderNotFoundException as e:
        print(f"Order not found error: {e.message}")
    except Exception as e:
        print(f"An error occurred: {e}")
    
    # Close!
    transport.close()


if __name__ == "__main__":
    test_order_service()
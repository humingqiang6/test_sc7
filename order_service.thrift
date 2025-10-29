namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an order item
struct OrderItem {
    1: i32 productId,
    2: string productName,
    3: i32 quantity,
    4: double price
}

// Define an order
struct Order {
    1: i64 orderId,
    2: string customerName,
    3: string customerEmail,
    4: list<OrderItem> items,
    5: double totalAmount,
    6: string status,
    7: i64 createdAt
}

// Exception for order not found
exception OrderNotFoundException {
    1: string message
}

// Exception for invalid order
exception InvalidOrderException {
    1: string message
}

// Define the order service
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: InvalidOrderException ioe),
    
    // Get an order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException onfe),
    
    // Update an order
    void updateOrder(1: Order order) throws (1: OrderNotFoundException onfe, 2: InvalidOrderException ioe),
    
    // Delete an order
    void deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException onfe),
    
    // List all orders for a customer
    list<Order> getOrdersByCustomer(1: string customerEmail),
    
    // Update order status
    void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException onfe)
}
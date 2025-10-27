namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Order status enumeration
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  SHIPPED = 2,
  DELIVERED = 3,
  CANCELLED = 4
}

// Order item structure
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Order structure
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: OrderStatus status,
  6: i64 createdAt,
  7: i64 updatedAt
}

// Request structure for creating an order
struct CreateOrderRequest {
  1: i64 userId,
  2: list<OrderItem> items
}

// Response structure for creating an order
struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: i64 orderId
}

// Request structure for getting an order
struct GetOrderRequest {
  1: i64 orderId
}

// Response structure for getting an order
struct GetOrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

// Request structure for updating order status
struct UpdateOrderStatusRequest {
  1: i64 orderId,
  2: OrderStatus status
}

// Response structure for updating order status
struct UpdateOrderStatusResponse {
  1: bool success,
  2: string message
}

// Order service definition
service OrderService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request),
  
  // Get order details by ID
  GetOrderResponse getOrder(1: GetOrderRequest request),
  
  // Update order status
  UpdateOrderStatusResponse updateOrderStatus(1: UpdateOrderStatusRequest request),
  
  // Get all orders for a user
  list<Order> getUserOrders(1: i64 userId),
  
  // Get all orders with a specific status
  list<Order> getOrdersByStatus(1: OrderStatus status)
}
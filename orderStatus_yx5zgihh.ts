/**
 * 订单状态枚举
 */
export enum OrderStatus {
  PENDING = 'PENDING',           // 待处理
  CONFIRMED = 'CONFIRMED',       // 已确认
  PROCESSING = 'PROCESSING',     // 处理中
  SHIPPED = 'SHIPPED',           // 已发货
  DELIVERED = 'DELIVERED',       // 已送达
  CANCELLED = 'CANCELLED',       // 已取消
  REFUNDED = 'REFUNDED',         // 已退款
  FAILED = 'FAILED'              // 失败
}

// 示例使用
console.log('订单状态枚举值:');
console.log(OrderStatus.PENDING);   // PENDING
console.log(OrderStatus.CONFIRMED); // CONFIRMED
console.log(OrderStatus.PROCESSING); // PROCESSING
console.log(OrderStatus.SHIPPED);   // SHIPPED
console.log(OrderStatus.DELIVERED); // DELIVERED
console.log(OrderStatus.CANCELLED); // CANCELLED
console.log(OrderStatus.REFUNDED);  // REFUNDED
console.log(OrderStatus.FAILED);    // FAILED
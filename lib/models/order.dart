import 'dish.dart';

enum OrderStatus { completed, ongoing, cancelled }

class OrderSummary {
  OrderSummary({
    required this.orderNumber,
    required this.date,
    required this.items,
    required this.total,
    required this.status,
    required this.deliveryAddress,
  });

  final String orderNumber;
  final DateTime date;
  final List<Dish> items;
  final double total;
  final OrderStatus status;
  final String deliveryAddress;
}

final mockOrders = <OrderSummary>[ 
  OrderSummary(
    orderNumber: '#8293',
    date: DateTime(2025, 12, 24, 19, 45),
    items: [
      mockDishes[0],
      mockDishes[2],
    ],
    total: 52.40,
    status: OrderStatus.completed,
    deliveryAddress: 'Santa Monica, CA',
  ),
  OrderSummary(
    orderNumber: '#7154',
    date: DateTime(2025, 11, 16, 18, 10),
    items: [
      mockDishes[1],
    ],
    total: 12.90,
    status: OrderStatus.ongoing,
    deliveryAddress: 'Venice Beach, CA',
  ),
  OrderSummary(
    orderNumber: '#6901',
    date: DateTime(2025, 10, 30, 12, 05),
    items: [
      mockDishes[0],
    ],
    total: 18.50,
    status: OrderStatus.cancelled,
    deliveryAddress: 'Beverly Hills, CA',
  ),
];

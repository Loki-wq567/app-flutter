import 'package:flutter/material.dart';

import '../models/order.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            _StatusFilterBar(),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: mockOrders.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final order = mockOrders[index];
                  return _OrderCard(order: order);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusFilterBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StatusChip(label: 'All Orders', selected: true),
        _StatusChip(label: 'Ongoing', selected: false),
        _StatusChip(label: 'Completed', selected: false),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label, style: TextStyle(color: selected ? Colors.black : Colors.grey[300], fontWeight: FontWeight.w600)),
      backgroundColor: selected ? Colors.greenAccent : Colors.grey[850],
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final OrderSummary order;

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusLabel;
    switch (order.status) {
      case OrderStatus.completed:
        statusColor = Colors.greenAccent;
        statusLabel = 'Delivered';
        break;
      case OrderStatus.ongoing:
        statusColor = Colors.orangeAccent;
        statusLabel = 'In Progress';
        break;
      case OrderStatus.cancelled:
        statusColor = Colors.redAccent;
        statusLabel = 'Cancelled';
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('#${order.orderNumber}', style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withAlpha((0.2 * 255).round()),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(statusLabel, style: TextStyle(color: statusColor, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(order.date.toLocal().toString().substring(0, 16), style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Text('Items: ${order.items.map((d) => d.name).join(', ')}', style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              Row(
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text('Reorder'),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                    ),
                    child: const Text('Details'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

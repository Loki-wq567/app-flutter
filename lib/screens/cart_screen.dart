import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/dish.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _promoController = TextEditingController(text: 'SEAFOD20');
  final List<CartItem> _items = [
    CartItem(dish: mockDishes[0], quantity: 1),
    CartItem(dish: mockDishes[1], quantity: 2),
  ];
  double get subtotal => _items.fold(0, (sum, item) => sum + item.dish.price * item.quantity);
  double get deliveryFee => 8.00;
  double get discount => 10.0;
  double get total => subtotal + deliveryFee - discount;

  void _updateQuantity(int index, int delta) {
    setState(() {
      final item = _items[index];
      final newQty = (item.quantity + delta).clamp(1, 99);
      item.quantity = newQty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {},
            tooltip: 'Clear cart',
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: _items.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return _CartItemCard(
                    item: item,
                    onChanged: (delta) => _updateQuantity(index, delta),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            _PromoCodeField(controller: _promoController),
            const SizedBox(height: 16),
            _OrderSummary(subtotal: subtotal, deliveryFee: deliveryFee, discount: discount, total: total),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  shape: const StadiumBorder(),
                ),
                child: const Text('Proceed to Checkout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 8),
            Text('Secure payment powered by Stripe', style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey[400])),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({
    required this.item,
    required this.onChanged,
  });

  final CartItem item;
  final void Function(int delta) onChanged;

  @override
  Widget build(BuildContext context) {
    final priceText = '\$${(item.dish.price * item.quantity).toStringAsFixed(2)}';
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item.dish.imageUrl,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.dish.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(item.dish.subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _QuantitySelector(onChanged: onChanged, quantity: item.quantity),
                    Text(priceText, style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  const _QuantitySelector({
    required this.onChanged,
    required this.quantity,
  });

  final void Function(int delta) onChanged;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.remove, size: 18),
            onPressed: () => onChanged(-1),
            splashRadius: 18,
          ),
          Text('$quantity', style: const TextStyle(fontWeight: FontWeight.w700)),
          IconButton(
            icon: const Icon(Icons.add, size: 18),
            onPressed: () => onChanged(1),
            splashRadius: 18,
          ),
        ],
      ),
    );
  }
}

class _PromoCodeField extends StatelessWidget {
  const _PromoCodeField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[900],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        hintText: 'Promo Code',
        hintStyle: TextStyle(color: Colors.grey[500]),
        suffixIcon: IconButton(
          icon: const Icon(Icons.check, color: Colors.greenAccent),
          onPressed: () {},
        ),
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({
    required this.subtotal,
    required this.deliveryFee,
    required this.discount,
    required this.total,
  });

  final double subtotal;
  final double deliveryFee;
  final double discount;
  final double total;

  @override
  Widget build(BuildContext context) {
    Widget row(String label, String value, {Color? valueColor}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey)),
              Text(value, style: TextStyle(color: valueColor ?? Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
        );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          row('Subtotal', '\$${subtotal.toStringAsFixed(2)}'),
          row('Delivery Fee', '\$${deliveryFee.toStringAsFixed(2)}'),
          row('Discount', '-\$${discount.toStringAsFixed(2)}', valueColor: Colors.greenAccent),
          const Divider(color: Colors.white12),
          row('Total', '\$${total.toStringAsFixed(2)}', valueColor: Colors.greenAccent),
        ],
      ),
    );
  }
}

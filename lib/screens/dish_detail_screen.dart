import 'package:flutter/material.dart';

import '../models/dish.dart';

class DishDetailScreen extends StatefulWidget {
  const DishDetailScreen({super.key, required this.dish});

  final Dish dish;

  @override
  State<DishDetailScreen> createState() => _DishDetailScreenState();
}

class _DishDetailScreenState extends State<DishDetailScreen> {
  String _spiceLevel = 'Mild';
  final Map<String, bool> _extras = {
    'Sweet Potato (Camote)': false,
    'Toasted Corn (Cancha)': false,
    'Extra Tiger’s Milk': false,
  };
  final _instructionsController = TextEditingController();
  int _quantity = 1;

  @override
  void dispose() {
    _instructionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dish = widget.dish;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail'),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                dish.imageUrl,
                height: 240,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(dish.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(dish.subtitle, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
                Text('\$${dish.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.greenAccent)),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text('${dish.rating} (${dish.reviewCount})', style: const TextStyle(color: Colors.grey)),
                const SizedBox(width: 12),
                const Icon(Icons.timer, color: Colors.grey, size: 18),
                const SizedBox(width: 4),
                const Text('10 min', style: TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 16),
            Text(dish.description, style: const TextStyle(height: 1.4)),
            const SizedBox(height: 18),
            const Text('Spice Level', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['Mild', 'Medium', 'Spicy'].map((level) {
                final selected = _spiceLevel == level;
                return ChoiceChip(
                  label: Text(level),
                  selected: selected,
                  selectedColor: Colors.greenAccent.withAlpha((0.25 * 255).round()),
                  labelStyle: TextStyle(color: selected ? Colors.white : Colors.grey[200]),
                  backgroundColor: Colors.grey[850],
                  onSelected: (_) => setState(() => _spiceLevel = level),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const Text('Extra Ingredients', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            ..._extras.keys.map((label) {
              return CheckboxListTile(
                activeColor: Colors.greenAccent,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                title: Text(label),
                subtitle: const Text('+\$1.50', style: TextStyle(color: Colors.grey)),
                value: _extras[label],
                onChanged: (checked) {
                  setState(() {
                    _extras[label] = checked ?? false;
                  });
                },
              );
            }),
            const SizedBox(height: 12),
            const Text('Special Instructions', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _instructionsController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'e.g. No cilantro, please...',
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                _QuantityChip(quantity: _quantity, onChanged: (v) => setState(() => _quantity = v)),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.add_shopping_cart, size: 20),
                    label: Text('Add to Cart - \$${(dish.price * _quantity).toStringAsFixed(2)}'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityChip extends StatelessWidget {
  const _QuantityChip({required this.quantity, required this.onChanged});

  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () => onChanged((quantity - 1).clamp(1, 99)),
            splashRadius: 18,
          ),
          Text('$quantity', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => onChanged((quantity + 1).clamp(1, 99)),
            splashRadius: 18,
          ),
        ],
      ),
    );
  }
}

// Лаборатори 3 · Даалгавар E — сагс (/cart).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // build()-ийн эхэнд watch — сагс өөрчлөгдөх бүрт дахин зурна.
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Сагс'),
        actions: [
          // Бонус B1: сагс хоослох (баталгаажуулалттай).
          if (!cart.isEmpty)
            IconButton(
              tooltip: 'Сагс хоослох',
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: () => _confirmClear(context),
            ),
        ],
      ),
      body: cart.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 64),
                  SizedBox(height: 12),
                  Text('Сагс хоосон байна'),
                ],
              ),
            )
          // E1. Мөр бүр зүүн тийш шудрахад устдаг.
          : ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, i) {
                final item = cart.items[i];
                return Dismissible(
                  key: ValueKey(item.product.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Theme.of(context).colorScheme.errorContainer,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete_outline),
                  ),
                  onDismissed: (_) => _removeWithUndo(context, item),
                  child: _CartItemTile(item: item),
                );
              },
            ),
      // E4. Нийт дүн — сагс хоосон биш үед л.
      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text('Нийт: ', style: Theme.of(context).textTheme.titleMedium),
                    // Үлдсэн зайг эзэлнэ (Spacer-ийн оронд); том дүн багтахгүй бол жижгэрнэ.
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          cart.totalPrice.asPrice,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    FilledButton.icon(
                      key: const Key('cart-checkout'),
                      onPressed: () => context.push('/checkout'),
                      icon: const Icon(Icons.payment),
                      label: const Text('Захиалах'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  /// Бонус B2: устгаад "Буцаах" товчтой SnackBar.
  void _removeWithUndo(BuildContext context, CartItem item) {
    final cart = context.read<CartProvider>();
    cart.remove(item.product.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${item.product.title} устгагдлаа'),
          action: SnackBarAction(
            label: 'Буцаах',
            // Өмнөх тоогоор нь буцааж нэмнэ.
            onPressed: () => cart.add(item.product, quantity: item.quantity),
          ),
        ),
      );
  }

  /// Бонус B1: `showDialog<bool>`-оор баталгаажуулаад хоослоно.
  Future<void> _confirmClear(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Сагс хоослох уу?'),
        content: const Text('Сагсанд байгаа бүх бараа устна.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Болих')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Хоослох')),
        ],
      ),
    );
    // await-ийн дараа виджет устсан байж болзошгүй тул шалгана.
    if (ok == true && context.mounted) {
      context.read<CartProvider>().clear();
    }
  }
}

/// Сагсны нэг мөр: нэр, мөрийн дүн, − тоо + товчнууд.
class _CartItemTile extends StatelessWidget {
  const _CartItemTile({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    return ListTile(
      title: Text(product.title),
      subtitle: Text(item.subtotal.asPrice),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Хасах',
            icon: const Icon(Icons.remove_circle_outline),
            // callback дотор read — сонсох шаардлагагүй.
            onPressed: () => context.read<CartProvider>().decrease(product.id),
          ),
          Text('${item.quantity}', style: Theme.of(context).textTheme.titleMedium),
          IconButton(
            tooltip: 'Нэмэх',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => _increase(context, product),
          ),
        ],
      ),
    );
  }

  // E3. Нөөцөөс хэтэрвэл апп унахгүй, SnackBar харуулна.
  void _increase(BuildContext context, Product product) {
    try {
      context.read<CartProvider>().add(product);
    } on OutOfStockException {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Нөөц хүрэлцэхгүй байна')));
    }
  }
}

// Лаборатори 3 · Даалгавар D — дуртай бараа (/favorites).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/favorites_provider.dart';
import '../widgets/product_image.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // D5. watch — жагсаалт өөрчлөгдөх бүрт дахин build хийнэ.
    final items = context.watch<FavoritesProvider>().items;

    return Scaffold(
      appBar: AppBar(title: const Text('Дуртай бараа')),
      body: items.isEmpty
          ? const Center(child: Text('Дуртай бараа алга'))
          : ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final p = items[i];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(width: 56, height: 56, child: ProductImage(url: p.thumbnail)),
                  ),
                  title: Text(p.title),
                  subtitle: Text(p.discountedPrice.asPrice),
                  trailing: IconButton(
                    tooltip: 'Дуртайгаас хасах',
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () => context.read<FavoritesProvider>().toggle(p),
                  ),
                  onTap: () => context.push('/product/${p.id}'),
                );
              },
            ),
    );
  }
}

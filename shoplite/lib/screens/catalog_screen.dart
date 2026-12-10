import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/catalog_utils.dart';
import '../models/product.dart';
import '../providers/catalog_provider.dart';
import '../providers/catalog_state.dart';
import '../widgets/error_view.dart';
import '../widgets/product_card.dart';
import '../widgets/skeleton_grid.dart';

/// Каталог: API-гаас хуудаслан ачаална (infinite scroll), pull-to-refresh,
/// debounce хайлт, ангиллын шүүлтүүр.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _scroll = ScrollController();
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  /// D6. Доод хэсэгт 300px-ээс бага үлдэхэд (_scroll.position.extentAfter < 300)
  /// `context.read<CatalogProvider>().loadMore()` дуудна.
  void _onScroll() {
    if (_scroll.position.extentAfter < 300) {
      context.read<CatalogProvider>().loadMore();
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Каталог')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _search,
              decoration: const InputDecoration(
                hintText: 'Бараа хайх',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: catalog.setQuery,
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final c in [null, ...catalog.categories])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c ?? 'Бүгд'),
                      selected: catalog.query.isEmpty && catalog.category == c,
                      onSelected: (_) {
                        _search.clear();
                        catalog.setCategory(c);
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(child: _buildBody(catalog)),
        ],
      ),
    );
  }

  /// Бонус B1: if-ийн гинжний оронд sealed төлөв дээр switch expression.
  Widget _buildBody(CatalogProvider catalog) {
    return switch (catalog.state) {
      CatalogLoading() => const SkeletonGrid(), // Бонус B2
      CatalogFailed(:final message) => ErrorView(message: message, onRetry: catalog.refresh),
      CatalogEmpty() => const Center(child: Text('Бараа олдсонгүй')),
      CatalogLoaded(:final products) => _buildGrid(catalog, products),
    };
  }

  Widget _buildGrid(CatalogProvider catalog, List<Product> products) {
    return RefreshIndicator(
      onRefresh: catalog.refresh,
      child: LayoutBuilder(
        builder: (context, constraints) => CustomScrollView(
          controller: _scroll,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: gridColumnCount(constraints.maxWidth),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                itemCount: products.length,
                itemBuilder: (context, i) => ProductCard(
                  product: products[i],
                  heroTag: 'product-${products[i].id}',
                  onTap: () => context.push('/product/${products[i].id}'),
                ),
              ),
            ),
            if (catalog.isLoadingMore)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 24),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
            if (catalog.error != null)
              SliverToBoxAdapter(
                child: Center(
                  child: TextButton(onPressed: catalog.refresh, child: Text(catalog.error!)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

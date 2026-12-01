import 'package:flutter/material.dart';
import '../components/product_card.dart';
import '../components/product_tile.dart';
import '../models/product.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final List<Product> items;
  final ThemeMode currentThemeMode;
  final VoidCallback onThemeSwitch;

  const CatalogPage({
    super.key,
    required this.items,
    required this.currentThemeMode,
    required this.onThemeSwitch,
  });

  Widget buildGridView(BuildContext context, int columns) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return ProductCard(
          product: item,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ProductDetailPage(product: item),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool darkModeOn = currentThemeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        centerTitle: true,
        leading: const Icon(Icons.terrain),
        title: const Text('Trail & Tour Catalog'),
        actions: [
          IconButton(
            onPressed: onThemeSwitch,
            tooltip:
                darkModeOn ? 'Switch to light theme' : 'Switch to dark theme',
            icon: Icon(
              darkModeOn ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double availableWidth = constraints.maxWidth;

          // Switch between list and grid based on available width.
          if (availableWidth < 600) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ProductTile(
                  product: item,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(product: item),
                      ),
                    );
                  },
                );
              },
            );
          } else if (availableWidth < 840) {
            return buildGridView(context, 2);
          } else {
            return buildGridView(context, 3);
          }
        },
      ),
    );
  }
}

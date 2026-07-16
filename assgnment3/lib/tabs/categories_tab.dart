import 'package:flutter/material.dart';
import '../models/product.dart';

class CategoriesTab extends StatelessWidget {
  final List<String> categories;
  final List<Product> allProducts;
  final Function(String) onCategoryTap;

  const CategoriesTab({
    super.key,
    required this.categories,
    required this.allProducts,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    List<String> cats = categories.where((c) => c != 'All').toList();
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: cats.length,
      itemBuilder: (context, i) {
        String cat = cats[i];
        int count = allProducts.where((p) => p.cat == cat).length;
        return GestureDetector(
          onTap: () => onCategoryTap(cat),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(9)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(cat, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('$count items', style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_grid.dart';

class HomeTab extends StatelessWidget {
  final TextEditingController searchCtrl;
  final String searchText;
  final String currentCategory;
  final String sortMode;
  final List<String> categories;
  final List<Product> categoryProducts;
  final List<Product> wishlist;
  final Function(String) onSearchChange;
  final Function(String) onCategoryTap;
  final VoidCallback onSortTap;
  final Function(Product) onWish;
  final Function(Product) onAddCart;

  const HomeTab({
    super.key,
    required this.searchCtrl,
    required this.searchText,
    required this.currentCategory,
    required this.sortMode,
    required this.categories,
    required this.categoryProducts,
    required this.wishlist,
    required this.onSearchChange,
    required this.onCategoryTap,
    required this.onSortTap,
    required this.onWish,
    required this.onAddCart,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: searchCtrl,
            onChanged: onSearchChange,
            decoration: InputDecoration(
              hintText: 'Search products...',
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              suffixIcon: searchText.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        searchCtrl.clear();
                        onSearchChange('');
                      },
                    ),
              filled: true,
              fillColor: const Color(0xFF1E1E1E),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
            ),
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: categories.length,
            itemBuilder: (context, i) {
              String cat = categories[i];
              bool isSel = cat == currentCategory;
              return GestureDetector(
                onTap: () => onCategoryTap(cat),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSel ? const Color(0xFFFF6B4A) : const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(cat, style: TextStyle(color: isSel ? Colors.white : Colors.grey[300])),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: onSortTap,
                child: Row(
                  children: [
                    Text(
                      sortMode == 'none' ? 'Default' : (sortMode == 'low' ? 'Price: Low to High' : 'Price: High to Low'),
                      style: const TextStyle(color: Color(0xFFFF6B4A), fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Icon(Icons.swap_vert, color: Color(0xFFFF6B4A), size: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: categoryProducts.isEmpty
              ? const Center(child: Text('No products found'))
              : ProductGrid(list: categoryProducts, wishlist: wishlist, onWish: onWish, onAddCart: onAddCart),
        ),
      ],
    );
  }
}

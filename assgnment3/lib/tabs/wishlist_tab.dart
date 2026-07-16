import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_grid.dart';

class WishlistTab extends StatelessWidget {
  final List<Product> wishlist;
  final Function(Product) onWish;
  final Function(Product) onAddCart;

  const WishlistTab({
    super.key,
    required this.wishlist,
    required this.onWish,
    required this.onAddCart,
  });

  @override
  Widget build(BuildContext context) {
    if (wishlist.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 50, color: Colors.grey),
            Text('Wishlist is empty'),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(12),
      child: ProductGrid(list: wishlist, wishlist: wishlist, onWish: onWish, onAddCart: onAddCart),
    );
  }
}

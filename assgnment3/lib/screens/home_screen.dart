import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_line.dart';
import '../tabs/home_tab.dart';
import '../tabs/categories_tab.dart';
import '../tabs/wishlist_tab.dart';
import '../tabs/profile_tab.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int cartCount = 0;
  String currentCategory = 'All';
  int currentTab = 0;
  String searchText = '';
  String sortMode = 'none';

  final TextEditingController searchCtrl = TextEditingController();
  final List<CartLine> cartItems = [];
  final List<Product> wishlist = [];

  final List<Product> allProducts = [
    Product('Nike Air Max', 8500, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEYUIl8ko_2fIDBBH7j3LBbJqHCoxUTB5JQMXxWhjnSg&s=10', 'Shoes'),
    Product('Leather Bag', 4200, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTi_XX5hWwV1xSKEDyCOTxRjYlGsxiKhQ-NAiBYsWAo6Q&s', 'Bags'),
    Product('Denim Jacket', 3600, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfelOSRGbtrWFAT54orXZ9IBLTgdDn5AT357eiJkaoSQ&s=10', 'Men'),
    Product('Floral Dress', 2900, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScNs2tbLU6Q7Cn8nPNUxf7h-r9p7pJ6jP8z5-o1FxVcg&s=10', 'Women'),
    Product('Sports Watch', 5400, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_suz_giqigOY5ozNLvCpVaR0P-YytYeOambv67s5STw&s=10', 'Accessories'),
    Product('Sneakers White', 6700, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQsZWY0gQ86rJWZoR-umydEJvmUXc5UMX-iny4TJ48h1A&s=10', 'Shoes'),
    Product('Sling Bag', 3100, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8xW6N5R_wRyF6Ut2zr8I4L-I39MtHQ12Eye1PjzPMcQ&s=10', 'Bags'),
    Product('Formal Shirt', 2200, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRyzUJkZ529oWD4gTf_VGY28i4EaBTpwp7142HDof3cDA&s=10', 'Men'),
  ];

  final List<String> categories = ['All', 'Men', 'Women', 'Shoes', 'Bags', 'Accessories'];

  List<Product> get categoryProducts {
    List<Product> temp = allProducts.where((p) {
      bool matchCat = currentCategory == 'All' || p.cat == currentCategory;
      bool matchSearch = p.name.toLowerCase().contains(searchText.toLowerCase());
      return matchCat && matchSearch;
    }).toList();

    if (sortMode == 'low') {
      temp.sort((a, b) => a.price.compareTo(b.price));
    } else if (sortMode == 'high') {
      temp.sort((a, b) => b.price.compareTo(a.price));
    }
    return temp;
  }

  void addToCart(Product p) {
    setState(() {
      int index = cartItems.indexWhere((line) => line.prod.name == p.name);
      if (index != -1) {
        cartItems[index].qty++;
      } else {
        cartItems.add(CartLine(p, 1));
      }
      cartCount++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${p.name} added to cart'), duration: const Duration(seconds: 1)),
    );
  }

  void toggleWish(Product p) {
    setState(() {
      wishlist.contains(p) ? wishlist.remove(p) : wishlist.add(p);
    });
  }

  void changeCategory(String c) {
    setState(() {
      currentCategory = c;
      currentTab = 0;
    });
  }

  void toggleSort() {
    setState(() {
      if (sortMode == 'none') {
        sortMode = 'low';
      } else if (sortMode == 'low') {
        sortMode = 'high';
      } else {
        sortMode = 'none';
      }
    });
  }

  void bumpQty(CartLine line, int change) {
    setState(() {
      line.qty += change;
      cartCount += change;
      if (line.qty <= 0) cartItems.remove(line);
    });
  }

  void openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CartScreen(lines: cartItems, onQty: bumpQty)),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('Sandooq', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Stack(
            children: [
              IconButton(icon: const Icon(Icons.shopping_cart_outlined), onPressed: openCart),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(color: Color(0xFFFF6B4A), shape: BoxShape.circle),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text('$cartCount', style: const TextStyle(fontSize: 10), textAlign: TextAlign.center),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1A1A1A),
        currentIndex: currentTab,
        selectedItemColor: const Color(0xFFFF6B4A),
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => currentTab = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (currentTab) {
      case 1:
        return CategoriesTab(categories: categories, allProducts: allProducts, onCategoryTap: changeCategory);
      case 2:
        return WishlistTab(wishlist: wishlist, onWish: toggleWish, onAddCart: addToCart);
      case 3:
        return ProfileTab(cartCount: cartCount, wishlistCount: wishlist.length);
      default:
        return HomeTab(
          searchCtrl: searchCtrl,
          searchText: searchText,
          currentCategory: currentCategory,
          sortMode: sortMode,
          categories: categories,
          categoryProducts: categoryProducts,
          wishlist: wishlist,
          onSearchChange: (val) => setState(() => searchText = val),
          onCategoryTap: changeCategory,
          onSortTap: toggleSort,
          onWish: toggleWish,
          onAddCart: addToCart,
        );
    }
  }
}

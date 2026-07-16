import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  final int cartCount;
  final int wishlistCount;

  const ProfileTab({super.key, required this.cartCount, required this.wishlistCount});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 38),
      children: [
        const Center(child: CircleAvatar(radius: 45, backgroundColor: Color(0xFFFF6B4A), child: Icon(Icons.person, size: 50))),
        const SizedBox(height: 14),
        const Center(child: Text('Guest User', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
        const Center(child: Text('guest@sandooq.com', style: TextStyle(color: Colors.grey))),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _statCard('Cart', '$cartCount'),
              _statCard('Wishlist', '$wishlistCount'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: Color(0xFFFF6B4A), fontWeight: FontWeight.bold, fontSize: 18)),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}

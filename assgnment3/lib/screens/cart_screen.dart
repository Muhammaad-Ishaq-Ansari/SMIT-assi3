import 'package:flutter/material.dart';
import '../models/cart_line.dart';

class CartScreen extends StatefulWidget {
  final List<CartLine> lines;
  final Function(CartLine, int) onQty;

  const CartScreen({super.key, required this.lines, required this.onQty});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    double total = widget.lines.fold(0, (sum, item) => sum + (item.prod.price * item.qty));
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart'), backgroundColor: const Color(0xFF1A1A1A)),
      body: widget.lines.isEmpty
          ? const Center(child: Text('Cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: widget.lines.length,
                    itemBuilder: (context, i) {
                      CartLine line = widget.lines[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(line.prod.img, width: 50, height: 50, fit: BoxFit.cover),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(line.prod.name),
                                  Text('Rs. ${line.prod.price.toInt()}', style: const TextStyle(color: Color(0xFFFF6B4A))),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove, size: 16),
                                  onPressed: () {
                                    widget.onQty(line, -1);
                                    setState(() {});
                                  },
                                ),
                                Text('${line.qty}'),
                                IconButton(
                                  icon: const Icon(Icons.add, size: 16),
                                  onPressed: () {
                                    widget.onQty(line, 1);
                                    setState(() {});
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: const Color(0xFF1A1A1A),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total: Rs. ${total.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

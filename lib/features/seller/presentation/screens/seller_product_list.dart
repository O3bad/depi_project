import 'package:flutter/material.dart';
import '../../../../widgets/seller_nav.dart';

class SellerProductList extends StatelessWidget {
  const SellerProductList({super.key});

  static const _products = [
    {'name': 'iPhone 14 Pro Max', 'price': 'AED 4,299', 'stock': 'In Stock: 14', 'category': 'Electronics', 'stockStatus': 'in'},
    {'name': 'Sony WH-1000XM5', 'price': 'AED 1,149', 'stock': 'Low Stock: 3', 'category': 'Audio', 'stockStatus': 'low'},
    {'name': 'Nespresso Essenza Mini', 'price': 'AED 499', 'stock': 'Out of Stock', 'category': 'Home', 'stockStatus': 'out'},
    {'name': 'MacBook Pro M2', 'price': 'AED 8,499', 'stock': 'In Stock: 8', 'category': 'Computers', 'stockStatus': 'in'},
    {'name': 'DJI Mini 3 Pro', 'price': 'AED 2,899', 'stock': 'In Stock: 5', 'category': 'Photography', 'stockStatus': 'in'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 128),
                children: [
                  const SizedBox(height: 16),
                  _FilterChips(),
                  const SizedBox(height: 16),
                  ..._products.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ProductCard(product: p),
                  )),
                ],
              ),
            ),
            const SellerNav(currentIndex: 1),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      decoration: const BoxDecoration(
        color: Color(0xFFC1A05B),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('My Products', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
              ),
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.sort),
                            title: const Text('Sort by Name'),
                            onTap: () => Navigator.pop(context),
                          ),
                          ListTile(
                            leading: const Icon(Icons.history),
                            title: const Text('Inventory History'),
                            onTap: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                child: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.more_vert, color: Color(0xFF006039)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 2)],
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search your inventory...',
                hintStyle: TextStyle(color: Color(0xFF666666), fontSize: 13),
                prefixIcon: Icon(Icons.search, color: Color(0xFF006039), size: 20),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Chip(label: 'Active', count: '42', isActive: true),
        const SizedBox(width: 8),
        _Chip(label: 'Out', count: '4', isActive: false, countColor: const Color(0xFFC1A05B)),
        const SizedBox(width: 8),
        _Chip(label: 'Draft', count: '2', isActive: false),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final String count;
  final bool isActive;
  final Color? countColor;
  const _Chip({required this.label, required this.count, required this.isActive, this.countColor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          children: [
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF006039))),
            const SizedBox(height: 4),
            Text(count, style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.w700,
              color: countColor ?? const Color(0xFF006039),
            )),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  const _ProductCard({required this.product});

  Color _stockColor(String status) {
    switch (status) {
      case 'low': return const Color(0xFFC1A05B);
      case 'out': return const Color(0xFFC1A05B);
      default: return const Color(0xFF006039);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 2)],
      ),
      child: Row(
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.image, color: Color(0xFFC1A05B)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product['name'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF006039)),
                      ),
                    ),
                    Row(
                      children: [
                        _IconBtn(Icons.edit_outlined, onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Edit product feature coming soon')),
                          );
                        }),
                        const SizedBox(width: 8),
                        _IconBtn(Icons.delete_outline, onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Product deleted')),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(product['price'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(product['stock'], style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: _stockColor(product['stockStatus']))),
                    ),
                    const SizedBox(width: 8),
                    Text(product['category'], style: const TextStyle(fontSize: 10, color: Color(0xFF666666))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  const _IconBtn(this.icon, {this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: const Color(0xFF006039)),
      ),
    );
  }
}

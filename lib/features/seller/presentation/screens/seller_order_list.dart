// Branded order list screen
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../widgets/seller_nav.dart';

class SellerOrderList extends StatelessWidget {
  const SellerOrderList({super.key});

  static const _orders = [
    {'id': '#ORD-7842', 'date': 'Today, 10:45 AM', 'customer': 'James Wilson', 'amount': 'AED 1,249.00', 'status': 'Pending', 'productImage': null},
    {'id': '#ORD-7839', 'date': 'Yesterday, 06:12 PM', 'customer': 'Sarah Ahmed', 'amount': 'AED 499.50', 'status': 'Pending', 'productImage': null},
    {'id': '#ORD-7835', 'date': '23 Oct, 02:30 PM', 'customer': 'Michael Chen', 'amount': 'AED 2,850.00', 'status': 'Pending', 'productImage': null},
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
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 128),
                children: _orders.map((o) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _OrderCard(order: o),
                )).toList(),
              ),
            ),
            const SellerNav(currentIndex: 3),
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
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFFC1A05B),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('Order Management', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
              ),
              _IconBtn(Icons.search, onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Search feature coming soon')),
                );
              }),
              const SizedBox(width: 8),
              _IconBtn(Icons.tune, onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => Container(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Filter Orders', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        ListTile(title: const Text('Last 7 Days'), onTap: () => Navigator.pop(context)),
                        ListTile(title: const Text('Last 30 Days'), onTap: () => Navigator.pop(context)),
                        ListTile(title: const Text('High Value First'), onTap: () => Navigator.pop(context)),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _TabChip(label: 'Pending', isActive: true),
                const SizedBox(width: 16),
                _TabChip(label: 'Processing', isActive: false),
                const SizedBox(width: 16),
                _TabChip(label: 'Shipped', isActive: false),
                const SizedBox(width: 16),
                _TabChip(label: 'Completed', isActive: false),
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
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.05),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: const Color(0xFF006039), size: 18),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool isActive;
  const _TabChip({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        border: isActive ? const Border(bottom: BorderSide(color: Color(0xFF1A1A1A), width: 2)) : null,
      ),
      child: Text(label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          color: isActive ? const Color(0xFF1A1A1A) : const Color(0x801A1A1A),
        )),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Map<String, dynamic> order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 2)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.shopping_bag, color: Color(0xFFC1A05B)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order['id'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF006039)),
                    ),
                    Text(
                      order['date'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11, color: Color(0xFF006039)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(order['status'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFFC1A05B))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Customer', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
              const Spacer(),
              const Text('Amount', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  order['customer'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF006039)),
                ),
              ),
              const SizedBox(width: 8),
              Text(order['amount'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
            ],
          ),
          const Divider(height: 24, color: Color(0xFFF3F4F6)),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => context.push('/seller/orders/7842'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC1A05B),
                      foregroundColor: const Color(0xFF1A1A1A),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('View Details', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.more_horiz, color: Color(0xFF006039)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

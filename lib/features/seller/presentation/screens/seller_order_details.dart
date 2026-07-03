import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SellerOrderDetails extends StatelessWidget {
  const SellerOrderDetails({super.key});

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
                children: [
                  _StatusCard(),
                  const SizedBox(height: 16),
                  _ShippingCard(),
                  const SizedBox(height: 16),
                  _OrderItemsCard(),
                  const SizedBox(height: 16),
                  _TotalCard(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            _BottomBar(),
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
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
      decoration: const BoxDecoration(
        color: Color(0xFFC1A05B),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: Color(0xFF006039)),
            ),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Order #ORD-7842', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
              SizedBox(height: 4),
              Text('Placed on Today, 10:45 AM', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0x99FFFFFF))),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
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
      child: Row(
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Current Status', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
              SizedBox(height: 4),
              Text('Pending Confirmation', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFFC1A05B))),
            ],
          ),
          const Spacer(),
          Container(
            width: 12, height: 12,
            decoration: const BoxDecoration(
              color: Color(0xFF006039),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

class _ShippingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 2)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Icon(Icons.local_shipping, color: Color(0xFF006039), size: 20),
                SizedBox(width: 8),
                Text('Shipping Details', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3F4F6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.person, color: Color(0xFFC1A05B)),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('James Wilson', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
                        Text('+971 50 123 4567', style: TextStyle(fontSize: 12, color: Color(0xFF006039))),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFF3F4F6)),
                  ),
                  child: const Text(
                    'Apartment 402, Al Salam Tower\nSheikh Zayed Road, Dubai\nUnited Arab Emirates',
                    style: TextStyle(fontSize: 12, color: Color(0xFF006039), height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderItemsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 2)],
      ),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Icon(Icons.shopping_bag, color: Color(0xFF006039), size: 20),
                SizedBox(width: 8),
                Expanded(child: Text('Order Items', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF006039)))),
                Text('3 Items', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF006039))),
              ],
            ),
          ),
          _ItemRow(
            name: 'Smart Wireless Headphones',
            variant: 'Color: Space Gray',
            qty: 1,
            price: 'AED 899.00',
          ),
          const Divider(height: 1, color: Color(0xFFF3F4F6)),
          _ItemRow(
            name: 'Premium Leather Case',
            variant: 'Material: Genuine Leather',
            qty: 2,
            price: 'AED 350.00',
          ),
        ],
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  final String name;
  final String variant;
  final int qty;
  final String price;
  const _ItemRow({required this.name, required this.variant, required this.qty, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          Container(
            width: 64, height: 64,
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
                Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
                const SizedBox(height: 4),
                Text(variant, style: const TextStyle(fontSize: 11, color: Color(0xFF006039))),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text('Qty: $qty', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF006039))),
                    const Spacer(),
                    Text(price, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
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

class _TotalCard extends StatelessWidget {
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
          _totalRow('Subtotal', 'AED 1,249.00'),
          const SizedBox(height: 12),
          _totalRow('Shipping Fee', 'AED 0.00'),
          const SizedBox(height: 12),
          _totalRow('Tax (5%)', 'AED 62.45'),
          const Divider(height: 24, color: Color(0xFFF3F4F6)),
          Row(
            children: [
              const Text('Order Total', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
              const Spacer(),
              const Text('AED 1,311.45', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _totalRow(String label, String value) {
    return Row(
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF006039))),
        const Spacer(),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF006039))),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Order Marked as Shipped!'),
                      backgroundColor: Color(0xFF006039),
                    ),
                  );
                },
                icon: const Icon(Icons.local_shipping, color: Color(0xFFC1A05B)),
                label: const Text('Mark as Shipped', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFFC1A05B))),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A1A1A),
                  foregroundColor: const Color(0xFFC1A05B),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.print_outlined),
                      title: const Text('Print Invoice'),
                      onTap: () => Navigator.pop(context),
                    ),
                    ListTile(
                      leading: const Icon(Icons.cancel_outlined, color: Colors.red),
                      title: const Text('Cancel Order', style: TextStyle(color: Colors.red)),
                      onTap: () => Navigator.pop(context),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              width: 56, height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Icon(Icons.more_horiz, color: Color(0xFF006039)),
            ),
          ),
        ],
      ),
    );
  }
}

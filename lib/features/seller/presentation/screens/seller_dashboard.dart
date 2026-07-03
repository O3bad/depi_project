import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../widgets/seller_nav.dart';

class SellerDashboard extends StatelessWidget {
  const SellerDashboard({super.key});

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
                padding: EdgeInsets.zero,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        _buildStatGrid(context),
                        const SizedBox(height: 24),
                        _SalesOverviewCard(),
                        const SizedBox(height: 24),
                        _RecentOrdersCard(),
                        const SizedBox(height: 96),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SellerNav(currentIndex: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildStatGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => context.push('/seller/earnings'),
            child: _StatCard(icon: Icons.account_balance, label: 'Total Revenue', value: 'AED 24,590', change: '+12%'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () => context.go('/seller/orders'),
            child: _StatCard(icon: Icons.receipt_long, label: 'Total Orders', value: '1,284', change: '+5%'),
          ),
        ),
      ],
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
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white24),
            child: const Icon(Icons.person, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Seller Center', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0x99FFFFFF))),
                Text('Elite Gadgets Store', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => context.push('/notifications'),
            child: _IconBadge(icon: Icons.notifications_outlined),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => context.go('/seller/profile'),
            child: _IconBadge(icon: Icons.settings_outlined),
          ),
        ],
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  const _IconBadge({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.05),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: const Color(0xFF006039), size: 20),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String change;
  const _StatCard({required this.icon, required this.label, required this.value, required this.change});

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFC1A05B).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: const Color(0xFF006039)),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(change, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF006039)),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF006039)),
          ),
        ],
      ),
    );
  }
}

class _SalesOverviewCard extends StatelessWidget {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Sales Overview', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Text('Weekly', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
                    SizedBox(width: 4),
                    Icon(Icons.keyboard_arrow_down, size: 14, color: Color(0xFF006039)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.show_chart, size: 48, color: Color(0xFFC1A05B)),
                    const SizedBox(height: 8),
                    const Text('Sales Chart', style: TextStyle(color: Color(0xFF666666))),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((d) =>
                        Text(d, style: const TextStyle(fontSize: 10, color: Color(0xFF1A1A1A)))
                      ).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentOrdersCard extends StatelessWidget {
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                const Text('Recent Orders', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
                const Spacer(),
                GestureDetector(
                  onTap: () => context.go('/seller/orders'),
                  child: const Text('See All', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF006039))),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward_ios, size: 10, color: Color(0xFF006039)),
              ],
            ),
          ),
          _OrderItem(name: 'iPhone 14 Pro Max', order: '#ORD-7721', time: '2 mins ago', price: 'AED 4,299', status: 'Processing'),
          const Divider(height: 1, color: Color(0xFFF3F4F6)),
          _OrderItem(name: 'Sony WH-1000XM5', order: '#ORD-7718', time: '1 hour ago', price: 'AED 1,149', status: 'Shipped'),
          const Divider(height: 1, color: Color(0xFFF3F4F6)),
          _OrderItem(name: 'Nespresso Essenza Mini', order: '#ORD-7715', time: '3 hours ago', price: 'AED 499', status: 'Pending'),
        ],
      ),
    );
  }
}

class _OrderItem extends StatelessWidget {
  final String name;
  final String order;
  final String time;
  final String price;
  final String status;
  const _OrderItem({required this.name, required this.order, required this.time, required this.price, required this.status});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.shopping_bag, color: Color(0xFF006039)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF006039)),
                ),
                const SizedBox(height: 2),
                Text(
                  '$order \u2022 $time',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: Color(0xFF666666)),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
              const SizedBox(height: 4),
              Text(status,
                style: TextStyle(
                  fontSize: 10, fontWeight: FontWeight.w700,
                  color: status == 'Pending' ? const Color(0xFFC1A05B) : const Color(0xFF006039),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

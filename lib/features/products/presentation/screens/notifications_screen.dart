import 'package:flutter/material.dart';
import '../../../../core/theme/saudi_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.darkGreen,
        foregroundColor: Colors.white,
        title: const Text('الإشعارات · Notifications'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return _NotificationTile(index: index);
        },
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final int index;
  const _NotificationTile({required this.index});

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Order Confirmed!',
      'Flash Sale Starting Soon!',
      'Price Drop on your Wishlist item',
      'Delivery Update',
      'Welcome to Noon!',
    ];
    final bodies = [
      'Your order #ORD-7842 has been confirmed and is being processed.',
      'Get up to 70% off on electronics. Sale starts at 12 PM!',
      'Samsung Galaxy S24 Ultra is now SAR 200 cheaper!',
      'Your package is out for delivery. Track it now.',
      'Thank you for joining us. Enjoy your shopping!',
    ];
    final icons = [
      Icons.check_circle_outline,
      Icons.bolt,
      Icons.trending_down,
      Icons.local_shipping_outlined,
      Icons.celebration,
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightGold,
              shape: BoxShape.circle,
            ),
            child: Icon(icons[index], color: AppColors.darkGreen, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titles[index],
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  bodies[index],
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '2 hours ago',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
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

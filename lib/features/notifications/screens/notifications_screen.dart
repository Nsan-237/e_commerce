import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifs = [
      _NotifItem('🛍️', 'Order Placed!', 'Your order ORD-001 has been placed successfully.', '2 min ago'),
      _NotifItem('🚚', 'Order Shipped', 'Your order ORD-002 is on its way!', '1 hour ago'),
      _NotifItem('⚡', 'Flash Deal!', '50% off on electronics – ends today!', '3 hours ago'),
      _NotifItem('✅', 'Delivered', 'Your order ORD-001 has been delivered.', 'Yesterday'),
      _NotifItem('🆕', 'New Arrivals', 'Check out the latest products just for you.', '2 days ago'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: notifs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final n = notifs[i];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: i < 2 ? AppColors.primaryLight : AppColors.cardBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(n.emoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(n.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text(n.body, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      const SizedBox(height: 6),
                      Text(n.time, style: const TextStyle(color: AppColors.textHint, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NotifItem {
  final String emoji, title, body, time;
  const _NotifItem(this.emoji, this.title, this.body, this.time);
}

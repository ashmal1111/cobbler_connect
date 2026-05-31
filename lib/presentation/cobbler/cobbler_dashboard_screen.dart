import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class CobblerDashboardScreen extends StatefulWidget {
  const CobblerDashboardScreen({super.key});

  @override
  State<CobblerDashboardScreen> createState() => _CobblerDashboardScreenState();
}

class _CobblerDashboardScreenState extends State<CobblerDashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const CobblerHomeTab(),
    const CobblerRequestsTab(),
    const CobblerOrdersTab(),
    const CobblerChatTab(),
    const CobblerProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.dashboard, 'Dashboard', 0),
            _buildNavItem(Icons.request_page, 'Requests', 1),
            _buildNavItem(Icons.shopping_bag, 'Orders', 2),
            _buildNavItem(Icons.chat_bubble, 'Chat', 3),
            _buildNavItem(Icons.person, 'Profile', 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? AppColors.onSecondaryContainer : AppColors.outline, size: 24),
            const SizedBox(height: 4),
            Text(label, style: AppTypography.labelSmall.copyWith(color: isSelected ? AppColors.onSecondaryContainer : AppColors.outline)),
          ],
        ),
      ),
    );
  }
}

class CobblerHomeTab extends StatelessWidget {
  const CobblerHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hello,', style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant)),
                Text('Master Cobbler', style: AppTypography.headlineSmall.copyWith(color: AppColors.primary)),
              ],
            ),
            backgroundColor: Colors.white,
            actions: [IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {})],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Stats Cards
                Row(
                  children: [
                    _buildStatCard('\$428.50', 'Today\'s Earnings', AppColors.primary),
                    const SizedBox(width: 12),
                    _buildStatCard('14', 'Active Jobs', AppColors.secondary),
                    const SizedBox(width: 12),
                    _buildStatCard('4.9', 'Rating', Colors.green),
                  ],
                ),
                const SizedBox(height: 24),
                // Quick Actions
                Row(
                  children: [
                    Expanded(child: _buildQuickAction('Update Availability', Icons.event_available, AppColors.primary)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildQuickAction('View Requests', Icons.pending_actions, AppColors.secondary)),
                  ],
                ),
                const SizedBox(height: 24),
                // Current Projects
                const Text('Current Projects', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                _buildProjectCard('Vintage Brogue', 'Sole Replacement', 'In Progress', 70),
                const SizedBox(height: 12),
                _buildProjectCard('Leather Oxfords', 'Deep Clean', 'Just Started', 25),
                const SizedBox(height: 12),
                _buildProjectCard('Designer Heels', 'Heel Repair', 'Quality Check', 90),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.outline)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: color),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildProjectCard(String name, String service, String status, int progress) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text(status, style: const TextStyle(fontSize: 11, color: AppColors.secondary)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(service, style: const TextStyle(fontSize: 12, color: AppColors.outline)),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: progress / 100, color: AppColors.primary),
          const SizedBox(height: 4),
          Text('$progress% Complete', style: const TextStyle(fontSize: 11, color: AppColors.outline)),
        ],
      ),
    );
  }
}

class CobblerRequestsTab extends StatelessWidget {
  const CobblerRequestsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Requests'), backgroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildRequestCard('Arthur Morgan', 'Boot Resole', '2.4 miles away', '\$85', 'Express'),
          const SizedBox(height: 12),
          _buildRequestCard('Elena Gilbert', 'Heel Tip', '0.8 miles away', '\$45', 'Standard'),
          const SizedBox(height: 12),
          _buildRequestCard('Marcus Holloway', 'Deep Clean', '4.2 miles away', '\$35', 'Suede'),
        ],
      ),
    );
  }

  Widget _buildRequestCard(String name, String service, String distance, String price, String tag) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(service, style: const TextStyle(fontSize: 12, color: AppColors.outline)),
                    Text(distance, style: const TextStyle(fontSize: 11, color: AppColors.outline)),
                  ],
                ),
              ),
              Text(price, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.secondary)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text('Accept'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(foregroundColor: AppColors.error),
                  child: const Text('Decline'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CobblerOrdersTab extends StatelessWidget {
  const CobblerOrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Active Orders'), backgroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildOrderCard('John Doe', 'Sole Replacement', 'In Progress', 'Due: Tomorrow', '\$45'),
          const SizedBox(height: 12),
          _buildOrderCard('Sarah J.', 'Leather Restoration', 'Picked Up', 'Due: Friday', '\$89'),
          const SizedBox(height: 12),
          _buildOrderCard('Michael R.', 'Deep Clean', 'Ready for Pickup', 'Ready Now', '\$35'),
        ],
      ),
    );
  }

  Widget _buildOrderCard(String name, String service, String status, String eta, String price) {
    Color statusColor = status == 'In Progress' ? Colors.orange : (status == 'Picked Up' ? AppColors.primary : Colors.green);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(service, style: const TextStyle(fontSize: 12, color: AppColors.outline)),
                    Text(eta, style: const TextStyle(fontSize: 11, color: AppColors.outline)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text(status, style: TextStyle(fontSize: 11, color: statusColor)),
                  ),
                  const SizedBox(height: 4),
                  Text(price, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: 0.6, color: AppColors.primary),
        ],
      ),
    );
  }
}

class CobblerChatTab extends StatelessWidget {
  const CobblerChatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Messages'), backgroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildConversation('James Dalton', 'When will my shoes be ready?', '10:30 AM', 1),
          _buildConversation('Sarah Chen', 'Great work on the boots!', 'Yesterday', 0),
          _buildConversation('Mike Ross', 'Need express service', '2 days ago', 3),
        ],
      ),
    );
  }

  Widget _buildConversation(String name, String lastMessage, String time, int unread) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 24, backgroundColor: AppColors.surfaceContainer, child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(time, style: const TextStyle(fontSize: 11, color: AppColors.outline)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  lastMessage,
                  style: TextStyle(
                    fontSize: 12,
                    color: unread > 0 ? AppColors.onSurface : AppColors.outline,
                    fontWeight: unread > 0 ? FontWeight.w600 : FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (unread > 0)
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
              child: Center(child: Text('$unread', style: const TextStyle(fontSize: 10, color: Colors.white))),
            ),
        ],
      ),
    );
  }
}

class CobblerProfileTab extends StatelessWidget {
  const CobblerProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shop Profile'), backgroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, backgroundColor: AppColors.surfaceContainer, child: Icon(Icons.store, size: 50, color: AppColors.outline)),
            const SizedBox(height: 16),
            const Text('Master Craft Shoes', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text('cobbler@cobblerconnect.com', style: TextStyle(fontSize: 14, color: AppColors.outline)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: AppColors.secondaryContainer.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
              child: const Text('Verified Artisan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.secondary)),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                _buildStatCard('124', 'Jobs'),
                const SizedBox(width: 12),
                _buildStatCard('4.9', 'Rating'),
                const SizedBox(width: 12),
                _buildStatCard('22', 'Years'),
              ],
            ),
            const SizedBox(height: 32),
            _buildMenuItem(Icons.edit, 'Shop Settings', 'Manage your shop details'),
            _buildMenuItem(Icons.price_change, 'Service Pricing', 'Update your rates'),
            _buildMenuItem(Icons.calendar_today, 'Working Hours', 'Set availability'),
            _buildMenuItem(Icons.analytics, 'Earnings', 'View your income'),
            _buildMenuItem(Icons.help_outline, 'Support', 'Help & Resources'),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () { Navigator.pushReplacementNamed(context, '/login'); },
              style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.error), foregroundColor: AppColors.error, minimumSize: const Size(double.infinity, 50)),
              child: const Text('Log Out'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.outline)),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.outline)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.outline),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../payment/checkout_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeTab(),
    const ExploreTab(),
    const OrdersTab(),
    const ChatTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 'Home', 0),
            _buildNavItem(Icons.explore, 'Explore', 1),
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
            Icon(
              icon,
              color: isSelected ? AppColors.onSecondaryContainer : AppColors.outline,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTypography.labelSmall.copyWith(
                color: isSelected ? AppColors.onSecondaryContainer : AppColors.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> filteredCobblers = [];

  final List<Map<String, dynamic>> allCobblers = [
    {'name': 'Master Craft Shoes', 'rating': 4.9, 'distance': '1.2 miles away', 'price': 45, 'specialty': 'Leather • Sole Repair', 'category': 'All'},
    {'name': 'The Sole Sanctuary', 'rating': 4.7, 'distance': '2.5 miles away', 'price': 30, 'specialty': 'Suede • Refurbishing', 'category': 'All'},
    {'name': 'Luxe Leather Studio', 'rating': 5.0, 'distance': '0.8 miles away', 'price': 89, 'specialty': 'Luxury Care • Boots', 'category': 'Boots'},
    {'name': 'Swift Stitch Express', 'rating': 4.8, 'distance': '1.5 miles away', 'price': 25, 'specialty': 'Express Repair • 24hrs', 'category': 'Express'},
    {'name': 'Formal Footwear Co', 'rating': 4.6, 'distance': '3.0 miles away', 'price': 55, 'specialty': 'Formal Shoes • Oxfords', 'category': 'Formal'},
    {'name': 'Heritage Restoration', 'rating': 4.9, 'distance': '2.0 miles away', 'price': 120, 'specialty': 'Vintage Restoration', 'category': 'Restoration'},
  ];

  @override
  void initState() {
    super.initState();
    filteredCobblers = allCobblers;
    _searchController.addListener(_filterCobblers);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterCobblers() {
    setState(() {
      String query = _searchController.text.toLowerCase();
      filteredCobblers = allCobblers.where((cobbler) {
        bool matchesCategory = selectedCategory == 'All' || cobbler['category'] == selectedCategory;
        bool matchesSearch = cobbler['name'].toLowerCase().contains(query) ||
            cobbler['specialty'].toLowerCase().contains(query);
        return matchesCategory && matchesSearch;
      }).toList();
    });
  }

  void _selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      _filterCobblers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          pinned: true,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello,', style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant)),
              Text('Artisan', style: AppTypography.headlineSmall.copyWith(color: AppColors.primary)),
            ],
          ),
          backgroundColor: Colors.white,
          actions: [
            IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () => _showNotifications(context)),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(30)),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: 'Search for cobblers or services...',
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCategoryChip('All', selectedCategory == 'All'),
                    _buildCategoryChip('Express', selectedCategory == 'Express'),
                    _buildCategoryChip('Formal', selectedCategory == 'Formal'),
                    _buildCategoryChip('Boots', selectedCategory == 'Boots'),
                    _buildCategoryChip('Restoration', selectedCategory == 'Restoration'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Featured Cobblers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  TextButton(onPressed: () => _showAllCobblers(context), child: const Text('View All')),
                ],
              ),
              const SizedBox(height: 16),
              ...filteredCobblers.map((cobbler) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildCobblerCard(
                  context,
                  name: cobbler['name'],
                  rating: cobbler['rating'],
                  distance: cobbler['distance'],
                  price: cobbler['price'],
                  specialty: cobbler['specialty'],
                ),
              )),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return GestureDetector(
      onTap: () => _selectCategory(label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(label, style: AppTypography.labelLarge.copyWith(
          color: isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant,
        )),
      ),
    );
  }

  Widget _buildCobblerCard(BuildContext context, {required String name, required double rating, required String distance, required double price, required String specialty}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              height: 160,
              width: double.infinity,
              color: AppColors.surfaceContainer,
              child: Center(child: Icon(Icons.store, size: 48, color: AppColors.outline)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
                    Row(children: [const Icon(Icons.star, size: 16, color: AppColors.secondary), const SizedBox(width: 4), Text(rating.toString())]),
                  ],
                ),
                const SizedBox(height: 4),
                Text(specialty, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: AppColors.outline),
                    const SizedBox(width: 4),
                    Text(distance, style: const TextStyle(fontSize: 12)),
                    const SizedBox(width: 16),
                    Text('From \$${price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => CheckoutScreen(
                        amount: price,
                        orderId: 'CC-${DateTime.now().millisecondsSinceEpoch}',
                        serviceName: name,
                      )));
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    child: const Text('Book Now'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Notifications', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            ListTile(leading: Icon(Icons.local_offer, color: AppColors.secondary), title: Text('Summer Sale!'), subtitle: Text('20% off on all repairs'), trailing: Text('2h ago')),
            ListTile(leading: Icon(Icons.build, color: AppColors.primary), title: Text('Order Update'), subtitle: Text('Your shoes are being repaired'), trailing: Text('1d ago')),
          ],
        ),
      ),
    );
  }

  void _showAllCobblers(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('All Cobblers'),
        content: SizedBox(width: double.maxFinite, child: ListView(shrinkWrap: true, children: allCobblers.map((c) => ListTile(title: Text(c['name']), subtitle: Text(c['specialty']), trailing: Text('\$${c['price']}'))).toList())),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
      ),
    );
  }
}

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Find Cobblers'), backgroundColor: Colors.white),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(30)),
              child: const TextField(decoration: InputDecoration(hintText: 'Search by location...', prefixIcon: Icon(Icons.search), border: InputBorder.none)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(children: [_buildFilterChip('Distance', true), const SizedBox(width: 8), _buildFilterChip('Rating', false), const SizedBox(width: 8), _buildFilterChip('Price', false)]),
          ),
          const SizedBox(height: 16),
          Container(
            height: 200,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(16)),
            child: const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.map, size: 48, color: AppColors.outline), SizedBox(height: 8), Text('Map View - Nearby Cobblers')])),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Nearby Cobblers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)), const Text('12 results', style: TextStyle(color: AppColors.outline))]),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildExploreCobblerCard(context, name: 'The Heritage Cobbler', area: 'Mayfair', distance: '0.8 mi', rating: 4.9, price: 45),
                const SizedBox(height: 12),
                _buildExploreCobblerCard(context, name: 'Stitch & Sole Lab', area: 'Shoreditch', distance: '2.3 mi', rating: 4.7, price: 30),
                const SizedBox(height: 12),
                _buildExploreCobblerCard(context, name: 'Artisan Walk', area: 'Chelsea', distance: '1.5 mi', rating: 5.0, price: 89),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: isSelected ? AppColors.primary : AppColors.surfaceContainer, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: AppTypography.labelLarge.copyWith(color: isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant)),
    );
  }

  Widget _buildExploreCobblerCard(BuildContext context, {required String name, required String area, required String distance, required double rating, required double price}) {
    return GestureDetector(
      onTap: () => _showCobblerDetails(context, name),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))]),
        child: Row(
          children: [
            Container(width: 60, height: 60, decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.store, color: AppColors.outline)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.w600))), Row(children: [const Icon(Icons.star, size: 14, color: AppColors.secondary), const SizedBox(width: 2), Text(rating.toString())])]),
                  const SizedBox(height: 4),
                  Text('$area • $distance', style: const TextStyle(fontSize: 12, color: AppColors.outline)),
                  const SizedBox(height: 4),
                  Text('From \$${price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCobblerDetails(BuildContext context, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(name),
        content: const Column(mainAxisSize: MainAxisSize.min, children: [Text('⭐ 4.9 ★★★★★'), SizedBox(height: 8), Text('Specializes in premium shoe repair'), SizedBox(height: 8), Text('📍 Available for pickup')]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CheckoutScreen(amount: 45, orderId: 'CC-12345', serviceName: 'Premium Service')));
            },
            child: const Text('Book Now'),
          ),
        ],
      ),
    );
  }
}

class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders'), backgroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildOrderCard(context, service: 'Sole Replacement', cobbler: 'Master Craft Shoes', date: 'Jan 15, 2024', status: 'Completed', price: 45),
          const SizedBox(height: 12),
          _buildOrderCard(context, service: 'Leather Restoration', cobbler: 'Luxe Leather Studio', date: 'Jan 10, 2024', status: 'In Progress', price: 89),
          const SizedBox(height: 12),
          _buildOrderCard(context, service: 'Cleaning & Polishing', cobbler: 'The Sole Sanctuary', date: 'Jan 5, 2024', status: 'Delivered', price: 30),
        ],
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, {required String service, required String cobbler, required String date, required String status, required double price}) {
    Color statusColor = status == 'Completed' ? Colors.green : (status == 'In Progress' ? Colors.orange : AppColors.primary);
    return GestureDetector(
      onTap: () => _showOrderDetails(context, service),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))]),
        child: Row(
          children: [
            Container(width: 60, height: 60, decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.shopping_bag, color: AppColors.outline)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(service, style: const TextStyle(fontWeight: FontWeight.w600)), Text(cobbler, style: const TextStyle(fontSize: 12, color: AppColors.outline)), Text(date, style: const TextStyle(fontSize: 11, color: AppColors.outline))])),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Text(status, style: TextStyle(fontSize: 11, color: statusColor))),
                const SizedBox(height: 4),
                Text('\$${price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showOrderDetails(BuildContext context, String orderName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Order Details - $orderName'),
        content: const Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Text('📦 Status: In Progress'), SizedBox(height: 8), Text('📍 Estimated Delivery: 2-3 days'), SizedBox(height: 8), Text('📞 Contact Cobbler: +91 98765 43210'), SizedBox(height: 8), Text('🔑 Tracking ID: CC-8821')]),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')), ElevatedButton(onPressed: () => _showTrackOrder(context), child: const Text('Track Order'))],
      ),
    );
  }

  void _showTrackOrder(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Track Order'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [const LinearProgressIndicator(value: 0.6), const SizedBox(height: 16), _buildStep('Order Placed', true), _buildStep('Picked Up', true), _buildStep('In Workshop', true), _buildStep('Out for Delivery', false), _buildStep('Delivered', false)]),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
      ),
    );
  }

  Widget _buildStep(String title, bool isCompleted) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [Icon(isCompleted ? Icons.check_circle : Icons.radio_button_unchecked, color: isCompleted ? Colors.green : AppColors.outline, size: 20), const SizedBox(width: 8), Text(title, style: TextStyle(color: isCompleted ? Colors.black : AppColors.outline))]),
    );
  }
}

class ChatTab extends StatelessWidget {
  const ChatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages'), backgroundColor: Colors.white, actions: [IconButton(icon: const Icon(Icons.edit), onPressed: () => _showNewChatDialog(context))]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildConversation(context, name: 'Marcus Thorne', lastMessage: 'The hand-stitched welt is complete...', time: '14:20', unread: 2, isOnline: true),
          _buildConversation(context, name: 'Elena Rossi', lastMessage: 'Your Oxford refurbishment is scheduled...', time: 'Yesterday', unread: 0, isOnline: false),
          _buildConversation(context, name: 'Julian Beck', lastMessage: 'Thank you for the review...', time: 'Oct 24', unread: 0, isOnline: false),
        ],
      ),
    );
  }

  Widget _buildConversation(BuildContext context, {required String name, required String lastMessage, required String time, required int unread, required bool isOnline}) {
    return GestureDetector(
      onTap: () => _openChat(context, name),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))]),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(radius: 24, backgroundColor: AppColors.surfaceContainer, child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.bold))),
                if (isOnline) Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle))),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.w600)), Text(time, style: const TextStyle(fontSize: 11, color: AppColors.outline))]),
                  const SizedBox(height: 4),
                  Text(lastMessage, style: TextStyle(fontSize: 12, color: unread > 0 ? AppColors.onSurface : AppColors.outline, fontWeight: unread > 0 ? FontWeight.w600 : FontWeight.w400), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            if (unread > 0) Container(width: 20, height: 20, decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle), child: Center(child: Text('$unread', style: const TextStyle(fontSize: 10, color: Colors.white)))),
          ],
        ),
      ),
    );
  }

  void _openChat(BuildContext context, String name) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 20, left: 20, right: 20),
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Chat with $name', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context))]),
            const Divider(),
            Expanded(
              child: ListView(
                children: [
                  _buildChatMessage('Hello! How can I help you?', false, '10:30 AM'),
                  _buildChatMessage('I need my shoes repaired', true, '10:32 AM'),
                  _buildChatMessage('Sure! Which shoes?', false, '10:33 AM'),
                  _buildChatMessage('My leather oxfords', true, '10:35 AM'),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(hintText: 'Type a message...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: IconButton(icon: const Icon(Icons.send, color: Colors.white, size: 18), onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Message sent!'))); }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showNewChatDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Message'),
        content: const TextField(decoration: InputDecoration(hintText: 'Enter cobbler name', prefixIcon: Icon(Icons.search))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Starting new conversation...'))); }, child: const Text('Start Chat')),
        ],
      ),
    );
  }

  Widget _buildChatMessage(String text, bool isMe, String time) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: isMe ? AppColors.secondary : Colors.grey[200], borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(text, style: TextStyle(color: isMe ? Colors.white : Colors.black)), Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey))]),
      ),
    );
  }
}

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool isDarkMode = false;
  String selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), backgroundColor: Colors.white, actions: [IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () => _showSettingsMenu(context))]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(onTap: () => _showEditProfile(context), child: const CircleAvatar(radius: 50, backgroundColor: AppColors.surfaceContainer, child: Icon(Icons.person, size: 50, color: AppColors.outline))),
            const SizedBox(height: 16),
            const Text('Artisan User', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text('artisan@cobblerconnect.com', style: TextStyle(fontSize: 14, color: AppColors.outline)),
            const SizedBox(height: 12),
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: AppColors.secondaryContainer.withOpacity(0.2), borderRadius: BorderRadius.circular(20)), child: Text('Gold Member', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.secondary))),
            const SizedBox(height: 32),
            Row(children: [_buildStatCard('12', 'Repairs', () => _showStatDetails('Repairs', 'Total repairs completed: 12')), _buildStatCard('4', 'Active', () => _showStatDetails('Active', 'Active orders: 4')), _buildStatCard('2.4k', 'Points', () => _showStatDetails('Points', 'Loyalty points: 2,400'))]),
            const SizedBox(height: 32),
            _buildMenuItem(Icons.person_outline, 'Account Settings', 'Personal details and security', () => _showSettingsPage(context, 'Account Settings')),
            _buildMenuItem(Icons.location_on_outlined, 'Address Book', 'Manage your delivery locations', () => _showAddressBook(context)),
            _buildMenuItem(Icons.payment_outlined, 'Payment Methods', 'Visa ending in 4242', () => _showPaymentMethods(context)),
            _buildMenuItem(Icons.settings_outlined, 'App Preferences', 'Language, Theme, Notifications', () => _showAppPreferences(context)),
            _buildMenuItem(Icons.help_outline, 'Support', 'FAQ and Customer Service', () => _showSupport(context)),
            const SizedBox(height: 24),
            OutlinedButton(onPressed: () => _showLogoutDialog(context), style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.error), foregroundColor: AppColors.error, minimumSize: const Size(double.infinity, 50)), child: const Text('Log Out')),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))]),
          child: Column(children: [Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)), const SizedBox(height: 4), Text(label, style: const TextStyle(fontSize: 12, color: AppColors.outline))]),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))]),
        child: Row(
          children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: AppColors.primary, size: 24)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)), const SizedBox(height: 2), Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.outline))])),
            const Icon(Icons.chevron_right, color: AppColors.outline),
          ],
        ),
      ),
    );
  }

  void _showStatDetails(String title, String message) { showDialog(context: context, builder: (context) => AlertDialog(title: Text(title), content: Text(message), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))])); }
  void _showSettingsPage(BuildContext context, String title) { showDialog(context: context, builder: (context) => AlertDialog(title: Text(title), content: const Text('Settings page coming soon!'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))])); }
  
  void _showAddressBook(BuildContext context) {
    showDialog(context: context, builder: (context) => AlertDialog(title: const Text('Address Book'), content: Column(mainAxisSize: MainAxisSize.min, children: const [ListTile(leading: Icon(Icons.home), title: Text('Home'), subtitle: Text('123 Main St, Downtown')), ListTile(leading: Icon(Icons.work), title: Text('Work'), subtitle: Text('456 Office Park, Business District'))]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')), ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Add New'))]));
  }
  
  void _showPaymentMethods(BuildContext context) {
    showDialog(context: context, builder: (context) => AlertDialog(title: const Text('Payment Methods'), content: Column(mainAxisSize: MainAxisSize.min, children: const [ListTile(leading: Icon(Icons.credit_card), title: Text('Visa ending in 4242'), subtitle: Text('Expires 12/25')), ListTile(leading: Icon(Icons.account_balance_wallet), title: Text('UPI ID'), subtitle: Text('user@okhdfcbank'))]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')), ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Add New'))]));
  }
  
  void _showAppPreferences(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('App Preferences', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              SwitchListTile(title: const Text('Dark Mode'), subtitle: const Text('Toggle dark theme'), value: isDarkMode, onChanged: (value) { setModalState(() => isDarkMode = value); setState(() => isDarkMode = value); }, activeColor: AppColors.primary),
              ListTile(title: const Text('Language'), subtitle: Text(selectedLanguage), trailing: DropdownButton<String>(value: selectedLanguage, items: const [DropdownMenuItem(value: 'English', child: Text('English')), DropdownMenuItem(value: 'Spanish', child: Text('Spanish')), DropdownMenuItem(value: 'Hindi', child: Text('Hindi'))], onChanged: (value) { if (value != null) { setModalState(() => selectedLanguage = value); setState(() => selectedLanguage = value); } })),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Save Changes')),
            ],
          ),
        ),
      ),
    );
  }
  
  void _showSupport(BuildContext context) {
    showDialog(context: context, builder: (context) => AlertDialog(title: const Text('Support'), content: Column(mainAxisSize: MainAxisSize.min, children: const [ListTile(leading: Icon(Icons.help_outline), title: Text('FAQ'), subtitle: Text('Frequently asked questions')), ListTile(leading: Icon(Icons.email), title: Text('Email Support'), subtitle: Text('support@cobblerconnect.com')), ListTile(leading: Icon(Icons.phone), title: Text('Call Us'), subtitle: Text('+91 98765 43210'))]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))]));
  }
  
  void _showEditProfile(BuildContext context) {
    showDialog(context: context, builder: (context) => AlertDialog(title: const Text('Edit Profile'), content: Column(mainAxisSize: MainAxisSize.min, children: const [TextField(decoration: InputDecoration(labelText: 'Name', hintText: 'Enter your name')), SizedBox(height: 12), TextField(decoration: InputDecoration(labelText: 'Email', hintText: 'Enter your email')), SizedBox(height: 12), TextField(decoration: InputDecoration(labelText: 'Phone', hintText: 'Enter your phone'))]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')), ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated!'))); Navigator.pop(context); }, child: const Text('Save'))]));
  }
  
  void _showSettingsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: const [Text('Settings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), SizedBox(height: 16), ListTile(leading: Icon(Icons.notifications), title: Text('Notifications'), subtitle: Text('Manage notification preferences'), trailing: Switch(value: true, onChanged: null)), ListTile(leading: Icon(Icons.security), title: Text('Privacy'), subtitle: Text('Manage privacy settings')), ListTile(leading: Icon(Icons.data_usage), title: Text('Data Usage'), subtitle: Text('Manage data preferences'))]),
      ),
    );
  }
  
  void _showLogoutDialog(BuildContext context) {
    showDialog(context: context, builder: (context) => AlertDialog(title: const Text('Log Out'), content: const Text('Are you sure you want to log out?'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')), ElevatedButton(onPressed: () { Navigator.pop(context); Navigator.pushReplacementNamed(context, '/login'); }, style: ElevatedButton.styleFrom(backgroundColor: AppColors.error), child: const Text('Log Out'))]));
  }
}

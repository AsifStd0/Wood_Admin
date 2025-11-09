import 'package:admin_wood_service/PaymentManagementScreen/payment_screen.dart';
import 'package:admin_wood_service/admin_setting/admin_setting_screen.dart';
import 'package:admin_wood_service/dashboard_screen.dart';
import 'package:admin_wood_service/order_management.dart/order_management_screen.dart';
import 'package:admin_wood_service/product_management/product_management_screen.dart';
import 'package:admin_wood_service/report/report_screen.dart';
import 'package:admin_wood_service/user_management.dart';
import 'package:flutter/material.dart';

class AdminDashboardWeb extends StatefulWidget {
  @override
  _AdminDashboardWebState createState() => _AdminDashboardWebState();
}

class _AdminDashboardWebState extends State<AdminDashboardWeb> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<AdminMenuItem> menuItems = [
    AdminMenuItem('Dashboard', Icons.dashboard, Colors.blue),
    AdminMenuItem('Users', Icons.people, Colors.green),
    AdminMenuItem('Products', Icons.inventory_2, Colors.orange),
    AdminMenuItem('Orders', Icons.shopping_cart, Colors.purple),
    AdminMenuItem('Payments', Icons.payment, Colors.red),
    AdminMenuItem('Reports', Icons.analytics, Colors.teal),
    AdminMenuItem('Settings', Icons.settings, Colors.grey),
  ];

  final List<Widget> _screens = [
    DashboardScreen(),
    UserManagementScreen(),
    ProductManagementScreen(),
    OrderManagementScreen(),
    PaymentManagementScreen(),
    ReportsScreen(),
    AdminSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.grey[50],
      body: Row(
        children: [
          // Sidebar Navigation
          _buildSidebar(),

          // Main Content Area
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                _buildAppBar(),

                // Main Content
                Expanded(child: _screens[_selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo and Header
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.forest,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Wood Service',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    Text(
                      'Admin Panel',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: menuItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isSelected = _selectedIndex == index;

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? item.color.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? Border.all(color: item.color.withOpacity(0.3))
                        : null,
                  ),
                  child: ListTile(
                    leading: Icon(
                      item.icon,
                      color: isSelected ? item.color : Colors.grey[600],
                      size: 20,
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                        color: isSelected ? item.color : Colors.grey[700],
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(Icons.arrow_right, color: item.color)
                        : null,
                    onTap: () => setState(() => _selectedIndex = index),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // User Profile & Logout
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
                    ),
                  ),
                  title: const Text(
                    'Admin User',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text('admin@woodservice.com'),
                  trailing: IconButton(
                    icon: const Icon(Icons.logout, color: Colors.red),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Page Title
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                menuItems[_selectedIndex].title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                _getSubtitle(_selectedIndex),
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),

          const Spacer(),

          // Search Bar
          Container(
            width: 300,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      hintStyle: TextStyle(color: Colors.grey[500]),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 24),

          // Notifications
          Stack(
            children: [
              IconButton(
                icon: Icon(
                  Icons.notifications_none,
                  color: Colors.grey[700],
                  size: 24,
                ),
                onPressed: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 16),

          // Quick Stats
          _buildQuickStat('Today', '\$2,450', Colors.green),
          const SizedBox(width: 16),
          _buildQuickStat('Users', '1,234', Colors.blue),
        ],
      ),
    );
  }

  Widget _buildQuickStat(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _getSubtitle(int index) {
    switch (index) {
      case 0:
        return 'Overview and analytics';
      case 1:
        return 'Manage buyers and sellers';
      case 2:
        return 'Product catalog management';
      case 3:
        return 'Order tracking and management';
      case 4:
        return 'Payment history and transactions';
      case 5:
        return 'Reports and analytics';
      case 6:
        return 'System configuration';
      default:
        return 'Admin Panel';
    }
  }
}

class AdminMenuItem {
  final String title;
  final IconData icon;
  final Color color;

  AdminMenuItem(this.title, this.icon, this.color);
}

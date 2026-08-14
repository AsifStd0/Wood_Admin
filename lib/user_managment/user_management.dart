import 'package:admin_wood_service/model/admin_model.dart';
import 'package:flutter/material.dart';

class UserManagementScreen extends StatefulWidget {
  @override
  _UserManagementScreenState createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  List<User> users = [
    User(
      id: '1',
      name: 'John Smith',
      email: 'john.smith@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 1, 15),
    ),
    User(
      id: '2',
      name: 'Sarah Johnson',
      email: 'sarah.j@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 20),
    ),
    User(
      id: '3',
      name: 'Mike Wilson',
      email: 'mike.wilson@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      isBlocked: true,
      joinDate: DateTime(2024, 1, 10),
    ),
    User(
      id: '4',
      name: 'Emma Davis',
      email: 'emma.davis@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 3, 5),
    ),
    User(
      id: '5',
      name: 'Robert Brown',
      email: 'robert.b@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 28),
    ),
    User(
      id: '6',
      name: 'Lisa Anderson',
      email: 'lisa.anderson@example.com',
      type: 'Seller',
      avatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 1, 30),
    ),
    User(
      id: '7',
      name: 'David Miller',
      email: 'david.m@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1507591064344-4c6ce005b128?w=150',
      isBlocked: true,
      joinDate: DateTime(2024, 3, 12),
    ),
    User(
      id: '8',
      name: 'Jennifer Taylor',
      email: 'jennifer.t@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 15),
    ),
    User(
      id: '9',
      name: 'Christopher Lee',
      email: 'chris.lee@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1519244703995-f4e0f30006d5?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 3, 1),
    ),
    User(
      id: '10',
      name: 'Amanda White',
      email: 'amanda.white@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1534751516642-a1af1ef26a56?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 22),
    ),
  ];

  String filter = 'All';
  String searchQuery = '';

  List<User> get filteredUsers {
    var filtered = users;

    // Apply search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (user) =>
                user.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                user.email.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    // Apply type filter
    if (filter == 'Buyers') {
      filtered = filtered.where((user) => user.type == 'Buyer').toList();
    } else if (filter == 'Sellers') {
      filtered = filtered.where((user) => user.type == 'Seller').toList();
    } else if (filter == 'Active') {
      filtered = filtered.where((user) => !user.isBlocked).toList();
    } else if (filter == 'Blocked') {
      filtered = filtered.where((user) => user.isBlocked).toList();
    }

    return filtered;
  }

  void _toggleBlockUser(User user) {
    setState(() {
      users = users.map((u) {
        if (u.id == user.id) {
          return User(
            id: u.id,
            name: u.name,
            email: u.email,
            type: u.type,
            avatar: u.avatar,
            isBlocked: !u.isBlocked,
            joinDate: u.joinDate,
          );
        }
        return u;
      }).toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${user.name} ${user.isBlocked ? 'unblocked' : 'blocked'}',
        ),
        backgroundColor: user.isBlocked ? Colors.green : Colors.red,
      ),
    );
  }

  void _viewUserDetails(User user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('User Details'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  backgroundImage: NetworkImage(user.avatar),
                  radius: 40,
                ),
              ),
              SizedBox(height: 16),
              _buildDetailRow('Name', user.name),
              _buildDetailRow('Email', user.email),
              _buildDetailRow('User Type', user.type),
              _buildDetailRow('Status', user.isBlocked ? 'Blocked' : 'Active'),
              _buildDetailRow('Join Date', _formatDate(user.joinDate)),
              _buildDetailRow('User ID', user.id),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          TextButton(
            onPressed: () {
              _toggleBlockUser(user);
              Navigator.pop(context);
            },
            child: Text(user.isBlocked ? 'Unblock User' : 'Block User'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Actions
          Row(
            children: [
              Text(
                'User Management',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Spacer(),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.add),
                label: Text('Add User'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
              SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.download),
                label: Text('Export'),
              ),
            ],
          ),
          SizedBox(height: 24),

          // Statistics Cards
          _buildStatisticsCards(),
          SizedBox(height: 24),

          // Filters and Search
          _buildFiltersRow(),
          SizedBox(height: 24),

          // Users Table
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: _buildUsersTable(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsCards() {
    final totalUsers = users.length;
    final buyers = users.where((u) => u.type == 'Buyer').length;
    final sellers = users.where((u) => u.type == 'Seller').length;
    final blocked = users.where((u) => u.isBlocked).length;

    return Row(
      children: [
        _buildStatCard(
          'Total Users',
          totalUsers.toString(),
          Icons.people,
          Colors.blue,
        ),
        SizedBox(width: 16),
        _buildStatCard('Buyers', buyers.toString(), Icons.person, Colors.green),
        SizedBox(width: 16),
        _buildStatCard(
          'Sellers',
          sellers.toString(),
          Icons.store,
          Colors.orange,
        ),
        SizedBox(width: 16),
        _buildStatCard('Blocked', blocked.toString(), Icons.block, Colors.red),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltersRow() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Search
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      onChanged: (value) => setState(() => searchQuery = value),
                      decoration: InputDecoration(
                        hintText: 'Search users by name or email...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 16),

          // Filter Chips
          Wrap(
            spacing: 8,
            children: ['All', 'Buyers', 'Sellers', 'Active', 'Blocked']
                .map(
                  (type) => FilterChip(
                    label: Text(type),
                    selected: filter == type,
                    onSelected: (selected) => setState(() => filter = type),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildUsersTable() {
    final displayUsers = filteredUsers;

    return displayUsers.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_outline, size: 60, color: Colors.grey[300]),
                SizedBox(height: 16),
                Text(
                  'No users found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                SizedBox(height: 8),
                Text(
                  'Try adjusting your search or filters',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
          )
        : SingleChildScrollView(
            child: DataTable(
              columns: const [
                DataColumn(label: Text('User')),
                DataColumn(label: Text('Type')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Join Date')),
                DataColumn(label: Text('Actions')),
              ],
              rows: displayUsers
                  .map(
                    (user) => DataRow(
                      cells: [
                        DataCell(
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: NetworkImage(user.avatar),
                              ),
                              SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    user.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    user.email,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: user.type == 'Buyer'
                                  ? Colors.blue.withOpacity(0.1)
                                  : Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              user.type,
                              style: TextStyle(
                                color: user.type == 'Buyer'
                                    ? Colors.blue
                                    : Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: user.isBlocked
                                  ? Colors.red.withOpacity(0.1)
                                  : Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              user.isBlocked ? 'Blocked' : 'Active',
                              style: TextStyle(
                                color: user.isBlocked
                                    ? Colors.red
                                    : Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        DataCell(Text(_formatDate(user.joinDate))),
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.visibility,
                                  size: 18,
                                  color: Colors.blue,
                                ),
                                onPressed: () => _viewUserDetails(user),
                              ),
                              IconButton(
                                icon: Icon(
                                  user.isBlocked
                                      ? Icons.lock_open
                                      : Icons.block,
                                  size: 18,
                                  color: user.isBlocked
                                      ? Colors.green
                                      : Colors.red,
                                ),
                                onPressed: () => _toggleBlockUser(user),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.edit,
                                  size: 18,
                                  color: Colors.orange,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
          );
  }
}

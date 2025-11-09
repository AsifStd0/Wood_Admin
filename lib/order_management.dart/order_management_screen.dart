import 'package:admin_wood_service/admin_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter/material.dart';

class OrderManagementScreen extends StatefulWidget {
  @override
  _OrderManagementScreenState createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends State<OrderManagementScreen> {
  List<Order> orders = [
    Order(
      id: 'ORD-001',
      buyerId: '1',
      buyerName: 'John Smith',
      sellerId: '2',
      sellerName: 'Sarah Johnson',
      items: [
        OrderItem(
          productId: '1',
          productName: 'Teak Wood Planks',
          quantity: 10,
          price: 120.0,
          image:
              'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
        ),
      ],
      totalAmount: 1200.0,
      status: 'delivered',
      paymentStatus: 'paid',
      orderDate: DateTime(2024, 3, 10),
      deliveryDate: DateTime(2024, 3, 15),
      shippingAddress: '123 Main St, New York, NY',
    ),
    Order(
      id: 'ORD-002',
      buyerId: '3',
      buyerName: 'Mike Wilson',
      sellerId: '4',
      sellerName: 'Emma Davis',
      items: [
        OrderItem(
          productId: '2',
          productName: 'Oak Wood Sheets',
          quantity: 5,
          price: 85.0,
          image:
              'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
        ),
      ],
      totalAmount: 425.0,
      status: 'shipped',
      paymentStatus: 'paid',
      orderDate: DateTime(2024, 3, 12),
      deliveryDate: null,
      shippingAddress: '456 Oak Ave, Los Angeles, CA',
    ),
  ];

  String filter = 'All';
  String searchQuery = '';

  // Responsive helper methods
  double _getResponsiveSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return size * 1.2;
    if (width > 800) return size;
    return size * 0.9;
  }

  double _getFontSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return size * 1.1;
    if (width > 800) return size;
    return size * 0.9;
  }

  List<Order> get filteredOrders {
    var filtered = orders;

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (order) =>
                order.id.toLowerCase().contains(searchQuery.toLowerCase()) ||
                order.buyerName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                order.sellerName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    if (filter != 'All') {
      filtered = filtered
          .where((order) => order.status == filter.toLowerCase())
          .toList();
    }

    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
        return Colors.blue;
      case 'shipped':
        return Colors.purple;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_getResponsiveSize(context, 20)),
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Text(
                'Order Management',
                style: TextStyle(
                  fontSize: _getFontSize(context, 22),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.download, size: _getFontSize(context, 18)),
                label: Text(
                  'Export',
                  style: TextStyle(fontSize: _getFontSize(context, 14)),
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: _getResponsiveSize(context, 20),
                    vertical: _getResponsiveSize(context, 12),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: _getResponsiveSize(context, 20)),

          // Statistics
          _buildStatisticsCards(context),
          SizedBox(height: _getResponsiveSize(context, 20)),

          // Filters
          _buildFiltersRow(context),
          SizedBox(height: _getResponsiveSize(context, 20)),

          // Orders Table
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(
                  _getResponsiveSize(context, 12),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _buildOrdersTable(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsCards(BuildContext context) {
    final totalOrders = orders.length;
    final pendingOrders = orders.where((o) => o.status == 'pending').length;
    final deliveredOrders = orders.where((o) => o.status == 'delivered').length;
    final totalRevenue = orders
        .where((o) => o.paymentStatus == 'paid')
        .fold(0.0, (sum, order) => sum + order.totalAmount);

    return Row(
      children: [
        _buildStatCard(
          context,
          'Total Orders',
          totalOrders.toString(),
          Icons.shopping_cart,
          Colors.blue,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Pending',
          pendingOrders.toString(),
          Icons.pending,
          Colors.orange,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Delivered',
          deliveredOrders.toString(),
          Icons.check_circle,
          Colors.green,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Revenue',
          '\$${totalRevenue.toStringAsFixed(0)}',
          Icons.attach_money,
          Colors.purple,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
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
            Container(
              padding: EdgeInsets.all(_getResponsiveSize(context, 10)),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: _getFontSize(context, 20)),
            ),
            SizedBox(width: _getResponsiveSize(context, 12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: _getResponsiveSize(context, 4)),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: _getFontSize(context, 18),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltersRow(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
      ),
      child: Row(
        children: [
          // Search
          Expanded(
            child: Container(
              height: _getResponsiveSize(context, 40),
              padding: EdgeInsets.symmetric(
                horizontal: _getResponsiveSize(context, 16),
              ),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(
                  _getResponsiveSize(context, 8),
                ),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    color: Colors.grey,
                    size: _getFontSize(context, 18),
                  ),
                  SizedBox(width: _getResponsiveSize(context, 8)),
                  Expanded(
                    child: TextField(
                      onChanged: (value) => setState(() => searchQuery = value),
                      decoration: InputDecoration(
                        hintText: 'Search orders...',
                        hintStyle: TextStyle(
                          fontSize: _getFontSize(context, 14),
                        ),
                        border: InputBorder.none,
                      ),
                      style: TextStyle(fontSize: _getFontSize(context, 14)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: _getResponsiveSize(context, 16)),

          // Filter Chips
          Wrap(
            spacing: _getResponsiveSize(context, 8),
            children: ['All', 'Pending', 'Confirmed', 'Shipped', 'Delivered']
                .map(
                  (type) => FilterChip(
                    label: Text(
                      type,
                      style: TextStyle(fontSize: _getFontSize(context, 12)),
                    ),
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

  Widget _buildOrdersTable(BuildContext context) {
    final displayOrders = filteredOrders;

    return displayOrders.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  size: _getFontSize(context, 50),
                  color: Colors.grey[300],
                ),
                SizedBox(height: _getResponsiveSize(context, 16)),
                Text(
                  'No orders found',
                  style: TextStyle(
                    fontSize: _getFontSize(context, 16),
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          )
        : SingleChildScrollView(
            child: DataTable(
              columnSpacing: _getResponsiveSize(context, 20),
              dataRowMinHeight: _getResponsiveSize(context, 60),
              columns: [
                DataColumn(
                  label: Text(
                    'Order ID',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Buyer',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Amount',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  numeric: true,
                ),
                DataColumn(
                  label: Text(
                    'Status',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Date',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Actions',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              rows: displayOrders
                  .map(
                    (order) => DataRow(
                      cells: [
                        DataCell(
                          Text(
                            order.id,
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            order.buyerName,
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            '\$${order.totalAmount.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: _getResponsiveSize(context, 8),
                              vertical: _getResponsiveSize(context, 4),
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(
                                order.status,
                              ).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                _getResponsiveSize(context, 4),
                              ),
                            ),
                            child: Text(
                              order.status.toUpperCase(),
                              style: TextStyle(
                                color: _getStatusColor(order.status),
                                fontSize: _getFontSize(context, 10),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            '${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year}',
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                            ),
                          ),
                        ),
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.visibility,
                                  size: _getFontSize(context, 16),
                                  color: Colors.blue,
                                ),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.edit,
                                  size: _getFontSize(context, 16),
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
// class OrderManagementScreen extends StatefulWidget {
//   @override
//   _OrderManagementScreenState createState() => _OrderManagementScreenState();
// }

// class _OrderManagementScreenState extends State<OrderManagementScreen> {
//   List<Order> orders = [
//     Order(
//       id: 'ORD-001',
//       buyerId: '1',
//       buyerName: 'John Smith',
//       sellerId: '2',
//       sellerName: 'Sarah Johnson',
//       items: [
//         OrderItem(
//           productId: '1',
//           productName: 'Teak Wood Planks',
//           quantity: 10,
//           price: 120.0,
//           image:
//               'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
//         ),
//       ],
//       totalAmount: 1200.0,
//       status: 'delivered',
//       paymentStatus: 'paid',
//       orderDate: DateTime(2024, 3, 10),
//       deliveryDate: DateTime(2024, 3, 15),
//       shippingAddress: '123 Main St, New York, NY',
//     ),
//     Order(
//       id: 'ORD-002',
//       buyerId: '3',
//       buyerName: 'Mike Wilson',
//       sellerId: '4',
//       sellerName: 'Emma Davis',
//       items: [
//         OrderItem(
//           productId: '2',
//           productName: 'Oak Wood Sheets',
//           quantity: 5,
//           price: 85.0,
//           image:
//               'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
//         ),
//       ],
//       totalAmount: 425.0,
//       status: 'shipped',
//       paymentStatus: 'paid',
//       orderDate: DateTime(2024, 3, 12),
//       deliveryDate: null,
//       shippingAddress: '456 Oak Ave, Los Angeles, CA',
//     ),
//     Order(
//       id: 'ORD-003',
//       buyerId: '5',
//       buyerName: 'Robert Brown',
//       sellerId: '6',
//       sellerName: 'Lisa Anderson',
//       items: [
//         OrderItem(
//           productId: '3',
//           productName: 'Pine Wood Beams',
//           quantity: 8,
//           price: 65.0,
//           image:
//               'https://images.unsplash.com/photo-1572981779307-38f8b0456222?w=400',
//         ),
//       ],
//       totalAmount: 520.0,
//       status: 'confirmed',
//       paymentStatus: 'paid',
//       orderDate: DateTime(2024, 3, 14),
//       deliveryDate: null,
//       shippingAddress: '789 Pine Rd, Chicago, IL',
//     ),
//     Order(
//       id: 'ORD-004',
//       buyerId: '7',
//       buyerName: 'David Miller',
//       sellerId: '8',
//       sellerName: 'Jennifer Taylor',
//       items: [
//         OrderItem(
//           productId: '4',
//           productName: 'Mahogany Blocks',
//           quantity: 3,
//           price: 200.0,
//           image:
//               'https://images.unsplash.com/photo-1595428774223-ef52624120d2?w=400',
//         ),
//       ],
//       totalAmount: 600.0,
//       status: 'pending',
//       paymentStatus: 'pending',
//       orderDate: DateTime(2024, 3, 15),
//       deliveryDate: null,
//       shippingAddress: '321 Cedar Ln, Miami, FL',
//     ),
//   ];

//   String filter = 'All';
//   String searchQuery = '';

//   List<Order> get filteredOrders {
//     var filtered = orders;

//     if (searchQuery.isNotEmpty) {
//       filtered = filtered
//           .where(
//             (order) =>
//                 order.id.toLowerCase().contains(searchQuery.toLowerCase()) ||
//                 order.buyerName.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ) ||
//                 order.sellerName.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ),
//           )
//           .toList();
//     }

//     if (filter != 'All') {
//       filtered = filtered
//           .where((order) => order.status == filter.toLowerCase())
//           .toList();
//     }

//     return filtered;
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'pending':
//         return Colors.orange;
//       case 'confirmed':
//         return Colors.blue;
//       case 'shipped':
//         return Colors.purple;
//       case 'delivered':
//         return Colors.green;
//       case 'cancelled':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   void _updateOrderStatus(Order order, String newStatus) {
//     setState(() {
//       orders = orders.map((o) {
//         if (o.id == order.id) {
//           return Order(
//             id: o.id,
//             buyerId: o.buyerId,
//             buyerName: o.buyerName,
//             sellerId: o.sellerId,
//             sellerName: o.sellerName,
//             items: o.items,
//             totalAmount: o.totalAmount,
//             status: newStatus,
//             paymentStatus: o.paymentStatus,
//             orderDate: o.orderDate,
//             deliveryDate: newStatus == 'delivered'
//                 ? DateTime.now()
//                 : o.deliveryDate,
//             shippingAddress: o.shippingAddress,
//           );
//         }
//         return o;
//       }).toList();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(20.dp),
//       color: Colors.grey[50],
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Row(
//             children: [
//               Text(
//                 'Order Management',
//                 style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
//               ),
//               const Spacer(),
//               ElevatedButton.icon(
//                 onPressed: () {},
//                 icon: Icon(Icons.download, size: 18.sp),
//                 label: Text('Export', style: TextStyle(fontSize: 14.sp)),
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: 20.dp,
//                     vertical: 12.dp,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 20.dp),

//           // Statistics
//           _buildStatisticsCards(),
//           SizedBox(height: 20.dp),

//           // Filters
//           _buildFiltersRow(),
//           SizedBox(height: 20.dp),

//           // Orders Table
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12.dp),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: _buildOrdersTable(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatisticsCards() {
//     final totalOrders = orders.length;
//     final pendingOrders = orders.where((o) => o.status == 'pending').length;
//     final deliveredOrders = orders.where((o) => o.status == 'delivered').length;
//     final totalRevenue = orders
//         .where((o) => o.paymentStatus == 'paid')
//         .fold(0.0, (sum, order) => sum + order.totalAmount);

//     return Row(
//       children: [
//         _buildStatCard(
//           'Total Orders',
//           totalOrders.toString(),
//           Icons.shopping_cart,
//           Colors.blue,
//         ),
//         SizedBox(width: 12.dp),
//         _buildStatCard(
//           'Pending',
//           pendingOrders.toString(),
//           Icons.pending,
//           Colors.orange,
//         ),
//         SizedBox(width: 12.dp),
//         _buildStatCard(
//           'Delivered',
//           deliveredOrders.toString(),
//           Icons.check_circle,
//           Colors.green,
//         ),
//         SizedBox(width: 12.dp),
//         _buildStatCard(
//           'Revenue',
//           '\$${totalRevenue.toStringAsFixed(0)}',
//           Icons.attach_money,
//           Colors.purple,
//         ),
//       ],
//     );
//   }

//   Widget _buildStatCard(
//     String title,
//     String value,
//     IconData icon,
//     Color color,
//   ) {
//     return Expanded(
//       child: Container(
//         padding: EdgeInsets.all(16.dp),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12.dp),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: EdgeInsets.all(10.dp),
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(icon, color: color, size: 20.sp),
//             ),
//             SizedBox(width: 12.dp),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
//                   ),
//                   SizedBox(height: 4.dp),
//                   Text(
//                     value,
//                     style: TextStyle(
//                       fontSize: 18.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildFiltersRow() {
//     return Container(
//       padding: EdgeInsets.all(16.dp),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.dp),
//       ),
//       child: Row(
//         children: [
//           // Search
//           Expanded(
//             child: Container(
//               height: 40.dp,
//               padding: EdgeInsets.symmetric(horizontal: 16.dp),
//               decoration: BoxDecoration(
//                 color: Colors.grey[50],
//                 borderRadius: BorderRadius.circular(8.dp),
//                 border: Border.all(color: Colors.grey[300]!),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.search, color: Colors.grey, size: 18.sp),
//                   SizedBox(width: 8.dp),
//                   Expanded(
//                     child: TextField(
//                       onChanged: (value) => setState(() => searchQuery = value),
//                       decoration: InputDecoration(
//                         hintText: 'Search orders...',
//                         hintStyle: TextStyle(fontSize: 14.sp),
//                         border: InputBorder.none,
//                       ),
//                       style: TextStyle(fontSize: 14.sp),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(width: 16.dp),

//           // Filter Chips
//           Wrap(
//             spacing: 8.dp,
//             children:
//                 [
//                       'All',
//                       'Pending',
//                       'Confirmed',
//                       'Shipped',
//                       'Delivered',
//                       'Cancelled',
//                     ]
//                     .map(
//                       (type) => FilterChip(
//                         label: Text(type, style: TextStyle(fontSize: 12.sp)),
//                         selected: filter == type,
//                         onSelected: (selected) => setState(() => filter = type),
//                       ),
//                     )
//                     .toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildOrdersTable() {
//     final displayOrders = filteredOrders;

//     return displayOrders.isEmpty
//         ? Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.shopping_cart_outlined,
//                   size: 50.sp,
//                   color: Colors.grey[300],
//                 ),
//                 SizedBox(height: 16.dp),
//                 Text(
//                   'No orders found',
//                   style: TextStyle(fontSize: 16.sp, color: Colors.grey),
//                 ),
//               ],
//             ),
//           )
//         : SingleChildScrollView(
//             child: DataTable(
//               columnSpacing: 20.dp,
//               dataRowMinHeight: 60.dp,
//               dataRowMaxHeight: 80.dp,
//               columns: [
//                 DataColumn(
//                   label: Text(
//                     'Order ID',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 DataColumn(
//                   label: Text(
//                     'Buyer',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 DataColumn(
//                   label: Text(
//                     'Seller',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 DataColumn(
//                   label: Text(
//                     'Amount',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   numeric: true,
//                 ),
//                 DataColumn(
//                   label: Text(
//                     'Status',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 DataColumn(
//                   label: Text(
//                     'Payment',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 DataColumn(
//                   label: Text(
//                     'Actions',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//               rows: displayOrders
//                   .map(
//                     (order) => DataRow(
//                       cells: [
//                         DataCell(
//                           Text(
//                             order.id,
//                             style: TextStyle(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           Text(
//                             order.buyerName,
//                             style: TextStyle(fontSize: 12.sp),
//                           ),
//                         ),
//                         DataCell(
//                           Text(
//                             order.sellerName,
//                             style: TextStyle(fontSize: 12.sp),
//                           ),
//                         ),
//                         DataCell(
//                           Text(
//                             '\$${order.totalAmount.toStringAsFixed(2)}',
//                             style: TextStyle(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: 8.dp,
//                               vertical: 4.dp,
//                             ),
//                             decoration: BoxDecoration(
//                               color: _getStatusColor(
//                                 order.status,
//                               ).withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(4.dp),
//                             ),
//                             child: Text(
//                               order.status.toUpperCase(),
//                               style: TextStyle(
//                                 color: _getStatusColor(order.status),
//                                 fontSize: 10.sp,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: 8.dp,
//                               vertical: 4.dp,
//                             ),
//                             decoration: BoxDecoration(
//                               color: order.paymentStatus == 'paid'
//                                   ? Colors.green.withOpacity(0.1)
//                                   : Colors.orange.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(4.dp),
//                             ),
//                             child: Text(
//                               order.paymentStatus.toUpperCase(),
//                               style: TextStyle(
//                                 color: order.paymentStatus == 'paid'
//                                     ? Colors.green
//                                     : Colors.orange,
//                                 fontSize: 10.sp,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           PopupMenuButton<String>(
//                             icon: Icon(Icons.more_vert, size: 18.sp),
//                             onSelected: (value) =>
//                                 _updateOrderStatus(order, value),
//                             itemBuilder: (context) => [
//                               PopupMenuItem(
//                                 value: 'pending',
//                                 child: Text(
//                                   'Mark as Pending',
//                                   style: TextStyle(fontSize: 12.sp),
//                                 ),
//                               ),
//                               PopupMenuItem(
//                                 value: 'confirmed',
//                                 child: Text(
//                                   'Mark as Confirmed',
//                                   style: TextStyle(fontSize: 12.sp),
//                                 ),
//                               ),
//                               PopupMenuItem(
//                                 value: 'shipped',
//                                 child: Text(
//                                   'Mark as Shipped',
//                                   style: TextStyle(fontSize: 12.sp),
//                                 ),
//                               ),
//                               PopupMenuItem(
//                                 value: 'delivered',
//                                 child: Text(
//                                   'Mark as Delivered',
//                                   style: TextStyle(fontSize: 12.sp),
//                                 ),
//                               ),
//                               PopupMenuItem(
//                                 value: 'cancelled',
//                                 child: Text(
//                                   'Cancel Order',
//                                   style: TextStyle(fontSize: 12.sp),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                   .toList(),
//             ),
//           );
//   }
// }

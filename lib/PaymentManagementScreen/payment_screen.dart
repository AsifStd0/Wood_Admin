import 'package:admin_wood_service/admin_model.dart';
import 'package:flutter/material.dart';

class PaymentManagementScreen extends StatefulWidget {
  @override
  _PaymentManagementScreenState createState() =>
      _PaymentManagementScreenState();
}

class _PaymentManagementScreenState extends State<PaymentManagementScreen> {
  List<Payment> payments = [
    Payment(
      id: 'PAY-001',
      orderId: 'ORD-001',
      userId: '1',
      userName: 'John Smith',
      amount: 1200.0,
      paymentMethod: 'Credit Card',
      status: 'success',
      paymentDate: DateTime(2024, 3, 10),
      transactionId: 'TXN-123456',
    ),
    Payment(
      id: 'PAY-002',
      orderId: 'ORD-002',
      userId: '3',
      userName: 'Mike Wilson',
      amount: 425.0,
      paymentMethod: 'PayPal',
      status: 'success',
      paymentDate: DateTime(2024, 3, 12),
      transactionId: 'TXN-123457',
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

  List<Payment> get filteredPayments {
    var filtered = payments;

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (payment) =>
                payment.transactionId.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                payment.userName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                payment.orderId.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    if (filter != 'All') {
      filtered = filtered
          .where((payment) => payment.status == filter.toLowerCase())
          .toList();
    }

    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'success':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      case 'refunded':
        return Colors.blue;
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
                'Payment Management',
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

          // Payments Table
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
              child: _buildPaymentsTable(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsCards(BuildContext context) {
    final totalPayments = payments.length;
    final successfulPayments = payments
        .where((p) => p.status == 'success')
        .length;
    final pendingPayments = payments.where((p) => p.status == 'pending').length;
    final totalRevenue = payments
        .where((p) => p.status == 'success')
        .fold(0.0, (sum, payment) => sum + payment.amount);

    return Row(
      children: [
        _buildStatCard(
          context,
          'Total Payments',
          totalPayments.toString(),
          Icons.payment,
          Colors.blue,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Successful',
          successfulPayments.toString(),
          Icons.check_circle,
          Colors.green,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Pending',
          pendingPayments.toString(),
          Icons.pending,
          Colors.orange,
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
                        hintText: 'Search payments...',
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
            children: ['All', 'Success', 'Pending', 'Failed']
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

  Widget _buildPaymentsTable(BuildContext context) {
    final displayPayments = filteredPayments;

    return displayPayments.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.payment_outlined,
                  size: _getFontSize(context, 50),
                  color: Colors.grey[300],
                ),
                SizedBox(height: _getResponsiveSize(context, 16)),
                Text(
                  'No payments found',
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
                    'Transaction ID',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'User',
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
                    'Method',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
              ],
              rows: displayPayments
                  .map(
                    (payment) => DataRow(
                      cells: [
                        DataCell(
                          Text(
                            payment.transactionId,
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            payment.userName,
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            '\$${payment.amount.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            payment.paymentMethod,
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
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
                                payment.status,
                              ).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                _getResponsiveSize(context, 4),
                              ),
                            ),
                            child: Text(
                              payment.status.toUpperCase(),
                              style: TextStyle(
                                color: _getStatusColor(payment.status),
                                fontSize: _getFontSize(context, 10),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            '${payment.paymentDate.day}/${payment.paymentDate.month}/${payment.paymentDate.year}',
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                            ),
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
// class PaymentManagementScreen extends StatefulWidget {
//   @override
//   _PaymentManagementScreenState createState() =>
//       _PaymentManagementScreenState();
// }

// class _PaymentManagementScreenState extends State<PaymentManagementScreen> {
//   List<Payment> payments = [
//     Payment(
//       id: 'PAY-001',
//       orderId: 'ORD-001',
//       userId: '1',
//       userName: 'John Smith',
//       amount: 1200.0,
//       paymentMethod: 'Credit Card',
//       status: 'success',
//       paymentDate: DateTime(2024, 3, 10),
//       transactionId: 'TXN-123456',
//     ),
//     Payment(
//       id: 'PAY-002',
//       orderId: 'ORD-002',
//       userId: '3',
//       userName: 'Mike Wilson',
//       amount: 425.0,
//       paymentMethod: 'PayPal',
//       status: 'success',
//       paymentDate: DateTime(2024, 3, 12),
//       transactionId: 'TXN-123457',
//     ),
//     Payment(
//       id: 'PAY-003',
//       orderId: 'ORD-003',
//       userId: '5',
//       userName: 'Robert Brown',
//       amount: 520.0,
//       paymentMethod: 'Bank Transfer',
//       status: 'success',
//       paymentDate: DateTime(2024, 3, 14),
//       transactionId: 'TXN-123458',
//     ),
//     Payment(
//       id: 'PAY-004',
//       orderId: 'ORD-004',
//       userId: '7',
//       userName: 'David Miller',
//       amount: 600.0,
//       paymentMethod: 'Credit Card',
//       status: 'pending',
//       paymentDate: DateTime(2024, 3, 15),
//       transactionId: 'TXN-123459',
//     ),
//     Payment(
//       id: 'PAY-005',
//       orderId: 'ORD-005',
//       userId: '9',
//       userName: 'Christopher Lee',
//       amount: 350.0,
//       paymentMethod: 'PayPal',
//       status: 'failed',
//       paymentDate: DateTime(2024, 3, 16),
//       transactionId: 'TXN-123460',
//     ),
//   ];

//   String filter = 'All';
//   String searchQuery = '';

//   List<Payment> get filteredPayments {
//     var filtered = payments;

//     if (searchQuery.isNotEmpty) {
//       filtered = filtered
//           .where(
//             (payment) =>
//                 payment.transactionId.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ) ||
//                 payment.userName.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ) ||
//                 payment.orderId.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ),
//           )
//           .toList();
//     }

//     if (filter != 'All') {
//       filtered = filtered
//           .where((payment) => payment.status == filter.toLowerCase())
//           .toList();
//     }

//     return filtered;
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'success':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'failed':
//         return Colors.red;
//       case 'refunded':
//         return Colors.blue;
//       default:
//         return Colors.grey;
//     }
//   }

//   IconData _getStatusIcon(String status) {
//     switch (status) {
//       case 'success':
//         return Icons.check_circle;
//       case 'pending':
//         return Icons.pending;
//       case 'failed':
//         return Icons.error;
//       case 'refunded':
//         return Icons.refresh;
//       default:
//         return Icons.help;
//     }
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
//                 'Payment Management',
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

//           // Payments Table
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
//               child: _buildPaymentsTable(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatisticsCards() {
//     final totalPayments = payments.length;
//     final successfulPayments = payments
//         .where((p) => p.status == 'success')
//         .length;
//     final pendingPayments = payments.where((p) => p.status == 'pending').length;
//     final totalRevenue = payments
//         .where((p) => p.status == 'success')
//         .fold(0.0, (sum, payment) => sum + payment.amount);

//     return Row(
//       children: [
//         _buildStatCard(
//           'Total Payments',
//           totalPayments.toString(),
//           Icons.payment,
//           Colors.blue,
//         ),
//         SizedBox(width: 12.dp),
//         _buildStatCard(
//           'Successful',
//           successfulPayments.toString(),
//           Icons.check_circle,
//           Colors.green,
//         ),
//         SizedBox(width: 12.dp),
//         _buildStatCard(
//           'Pending',
//           pendingPayments.toString(),
//           Icons.pending,
//           Colors.orange,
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
//                         hintText: 'Search payments...',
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
//             children: ['All', 'Success', 'Pending', 'Failed', 'Refunded']
//                 .map(
//                   (type) => FilterChip(
//                     label: Text(type, style: TextStyle(fontSize: 12.sp)),
//                     selected: filter == type,
//                     onSelected: (selected) => setState(() => filter = type),
//                   ),
//                 )
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPaymentsTable() {
//     final displayPayments = filteredPayments;

//     return displayPayments.isEmpty
//         ? Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.payment_outlined,
//                   size: 50.sp,
//                   color: Colors.grey[300],
//                 ),
//                 SizedBox(height: 16.dp),
//                 Text(
//                   'No payments found',
//                   style: TextStyle(fontSize: 16.sp, color: Colors.grey),
//                 ),
//               ],
//             ),
//           )
//         : SingleChildScrollView(
//             child: DataTable(
//               columnSpacing: 20.dp,
//               dataRowMinHeight: 60.dp,
//               columns: [
//                 DataColumn(
//                   label: Text(
//                     'Transaction ID',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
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
//                     'User',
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
//                     'Method',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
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
//                     'Date',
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
//               rows: displayPayments
//                   .map(
//                     (payment) => DataRow(
//                       cells: [
//                         DataCell(
//                           Text(
//                             payment.transactionId,
//                             style: TextStyle(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           Text(
//                             payment.orderId,
//                             style: TextStyle(fontSize: 12.sp),
//                           ),
//                         ),
//                         DataCell(
//                           Text(
//                             payment.userName,
//                             style: TextStyle(fontSize: 12.sp),
//                           ),
//                         ),
//                         DataCell(
//                           Text(
//                             '\$${payment.amount.toStringAsFixed(2)}',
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
//                               color: Colors.blue.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(4.dp),
//                             ),
//                             child: Text(
//                               payment.paymentMethod,
//                               style: TextStyle(
//                                 color: Colors.blue,
//                                 fontSize: 10.sp,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           Row(
//                             children: [
//                               Icon(
//                                 _getStatusIcon(payment.status),
//                                 size: 16.sp,
//                                 color: _getStatusColor(payment.status),
//                               ),
//                               SizedBox(width: 6.dp),
//                               Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: 8.dp,
//                                   vertical: 4.dp,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: _getStatusColor(
//                                     payment.status,
//                                   ).withOpacity(0.1),
//                                   borderRadius: BorderRadius.circular(4.dp),
//                                 ),
//                                 child: Text(
//                                   payment.status.toUpperCase(),
//                                   style: TextStyle(
//                                     color: _getStatusColor(payment.status),
//                                     fontSize: 10.sp,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         DataCell(
//                           Text(
//                             '${payment.paymentDate.day}/${payment.paymentDate.month}/${payment.paymentDate.year}',
//                             style: TextStyle(fontSize: 12.sp),
//                           ),
//                         ),
//                         DataCell(
//                           Row(
//                             children: [
//                               IconButton(
//                                 icon: Icon(
//                                   Icons.visibility,
//                                   size: 16.sp,
//                                   color: Colors.blue,
//                                 ),
//                                 onPressed: () {},
//                               ),
//                               if (payment.status == 'pending')
//                                 IconButton(
//                                   icon: Icon(
//                                     Icons.check,
//                                     size: 16.sp,
//                                     color: Colors.green,
//                                   ),
//                                   onPressed: () {},
//                                 ),
//                               if (payment.status == 'success')
//                                 IconButton(
//                                   icon: Icon(
//                                     Icons.refresh,
//                                     size: 16.sp,
//                                     color: Colors.orange,
//                                   ),
//                                   onPressed: () {},
//                                 ),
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

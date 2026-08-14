import 'package:admin_wood_service/model/admin_model.dart';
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
        : Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                _getResponsiveSize(context, 12),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: constraints.maxWidth),
                    child: DataTable(
                      columnSpacing: _getResponsiveSize(context, 20),
                      dataRowMinHeight: _getResponsiveSize(
                        context,
                        60,
                      ), // Make sure this is reasonable
                      dataRowMaxHeight: _getResponsiveSize(
                        context,
                        80,
                      ), // Add max height
                      headingRowHeight: _getResponsiveSize(context, 50),
                      columns: [
                        DataColumn(
                          label: Container(
                            constraints: BoxConstraints(minWidth: 120),
                            child: Text(
                              'Transaction ID',
                              style: TextStyle(
                                fontSize: _getFontSize(context, 12),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Container(
                            constraints: BoxConstraints(minWidth: 100),
                            child: Text(
                              'User',
                              style: TextStyle(
                                fontSize: _getFontSize(context, 12),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Container(
                            constraints: BoxConstraints(minWidth: 80),
                            child: Text(
                              'Amount',
                              style: TextStyle(
                                fontSize: _getFontSize(context, 12),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          numeric: true,
                        ),
                        DataColumn(
                          label: Container(
                            constraints: BoxConstraints(minWidth: 100),
                            child: Text(
                              'Method',
                              style: TextStyle(
                                fontSize: _getFontSize(context, 12),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Container(
                            constraints: BoxConstraints(minWidth: 100),
                            child: Text(
                              'Status',
                              style: TextStyle(
                                fontSize: _getFontSize(context, 12),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Container(
                            constraints: BoxConstraints(minWidth: 100),
                            child: Text(
                              'Date',
                              style: TextStyle(
                                fontSize: _getFontSize(context, 12),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                      rows: displayPayments
                          .map(
                            (payment) => DataRow(
                              cells: [
                                DataCell(
                                  Container(
                                    constraints: BoxConstraints(minWidth: 120),
                                    child: Text(
                                      payment.transactionId,
                                      style: TextStyle(
                                        fontSize: _getFontSize(context, 12),
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    constraints: BoxConstraints(minWidth: 100),
                                    child: Text(
                                      payment.userName,
                                      style: TextStyle(
                                        fontSize: _getFontSize(context, 12),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    constraints: BoxConstraints(minWidth: 80),
                                    child: Text(
                                      '\$${payment.amount.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: _getFontSize(context, 12),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    constraints: BoxConstraints(minWidth: 100),
                                    child: Text(
                                      payment.paymentMethod,
                                      style: TextStyle(
                                        fontSize: _getFontSize(context, 12),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    constraints: BoxConstraints(minWidth: 100),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: _getResponsiveSize(
                                          context,
                                          8,
                                        ),
                                        vertical: _getResponsiveSize(
                                          context,
                                          4,
                                        ),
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
                                          color: _getStatusColor(
                                            payment.status,
                                          ),
                                          fontSize: _getFontSize(context, 10),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    constraints: BoxConstraints(minWidth: 100),
                                    child: Text(
                                      '${payment.paymentDate.day}/${payment.paymentDate.month}/${payment.paymentDate.year}',
                                      style: TextStyle(
                                        fontSize: _getFontSize(context, 12),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
                );
              },
            ),
          );
  }
}

// import 'package:admin_wood_service/model/admin_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_sizer/flutter_sizer.dart';
// import 'package:flutter/material.dart';

// class ReportsScreen extends StatefulWidget {
//   @override
//   _ReportsScreenState createState() => _ReportsScreenState();
// }

// class _ReportsScreenState extends State<ReportsScreen> {
//   String selectedReportType = 'sales';
//   DateTimeRange? dateRange;

//   // Responsive helper methods
//   double _getResponsiveSize(BuildContext context, double size) {
//     final width = MediaQuery.of(context).size.width;
//     if (width > 1200) return size * 1.2;
//     if (width > 800) return size;
//     return size * 0.9;
//   }

//   double _getFontSize(BuildContext context, double size) {
//     final width = MediaQuery.of(context).size.width;
//     if (width > 1200) return size * 1.1;
//     if (width > 800) return size;
//     return size * 0.9;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(_getResponsiveSize(context, 20)),
//       color: Colors.grey[50],
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Text(
//             'Reports & Analytics',
//             style: TextStyle(
//               fontSize: _getFontSize(context, 22),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: _getResponsiveSize(context, 20)),

//           // Report Controls
//           _buildReportControls(context),
//           SizedBox(height: _getResponsiveSize(context, 20)),

//           // Key Metrics
//           _buildKeyMetrics(context),
//           SizedBox(height: _getResponsiveSize(context, 20)),

//           // Charts Section
//           Expanded(child: _buildChartsSection(context)),
//         ],
//       ),
//     );
//   }

//   Widget _buildReportControls(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // Report Type
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Report Type',
//                 style: TextStyle(
//                   fontSize: _getFontSize(context, 14),
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               SizedBox(height: _getResponsiveSize(context, 8)),
//               Container(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: _getResponsiveSize(context, 12),
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[50],
//                   borderRadius: BorderRadius.circular(
//                     _getResponsiveSize(context, 8),
//                   ),
//                   border: Border.all(color: Colors.grey[300]!),
//                 ),
//                 child: DropdownButton<String>(
//                   value: selectedReportType,
//                   onChanged: (value) =>
//                       setState(() => selectedReportType = value!),
//                   items: [
//                     DropdownMenuItem(
//                       value: 'sales',
//                       child: Text(
//                         'Sales Report',
//                         style: TextStyle(fontSize: _getFontSize(context, 12)),
//                       ),
//                     ),
//                     DropdownMenuItem(
//                       value: 'user',
//                       child: Text(
//                         'User Analytics',
//                         style: TextStyle(fontSize: _getFontSize(context, 12)),
//                       ),
//                     ),
//                     DropdownMenuItem(
//                       value: 'product',
//                       child: Text(
//                         'Product Performance',
//                         style: TextStyle(fontSize: _getFontSize(context, 12)),
//                       ),
//                     ),
//                     DropdownMenuItem(
//                       value: 'revenue',
//                       child: Text(
//                         'Revenue Analysis',
//                         style: TextStyle(fontSize: _getFontSize(context, 12)),
//                       ),
//                     ),
//                   ],
//                   underline: const SizedBox(),
//                   icon: Icon(
//                     Icons.arrow_drop_down,
//                     size: _getFontSize(context, 20),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(width: _getResponsiveSize(context, 20)),

//           // Generate Report Button
//           ElevatedButton.icon(
//             onPressed: () {},
//             icon: Icon(Icons.analytics, size: _getFontSize(context, 18)),
//             label: Text(
//               'Generate Report',
//               style: TextStyle(fontSize: _getFontSize(context, 14)),
//             ),
//             style: ElevatedButton.styleFrom(
//               padding: EdgeInsets.symmetric(
//                 horizontal: _getResponsiveSize(context, 20),
//                 vertical: _getResponsiveSize(context, 12),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildKeyMetrics(BuildContext context) {
//     return Row(
//       children: [
//         _buildMetricCard(
//           context,
//           'Total Revenue',
//           '\$85,670',
//           '+12%',
//           Icons.attach_money,
//           Colors.green,
//         ),
//         SizedBox(width: _getResponsiveSize(context, 12)),
//         _buildMetricCard(
//           context,
//           'Total Orders',
//           '1,234',
//           '+8%',
//           Icons.shopping_cart,
//           Colors.blue,
//         ),
//         SizedBox(width: _getResponsiveSize(context, 12)),
//         _buildMetricCard(
//           context,
//           'Active Users',
//           '2,345',
//           '+15%',
//           Icons.people,
//           Colors.orange,
//         ),
//         SizedBox(width: _getResponsiveSize(context, 12)),
//         _buildMetricCard(
//           context,
//           'Products Sold',
//           '567',
//           '+5%',
//           Icons.inventory_2,
//           Colors.purple,
//         ),
//       ],
//     );
//   }

//   Widget _buildMetricCard(
//     BuildContext context,
//     String title,
//     String value,
//     String growth,
//     IconData icon,
//     Color color,
//   ) {
//     return Expanded(
//       child: Container(
//         padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   padding: EdgeInsets.all(_getResponsiveSize(context, 8)),
//                   decoration: BoxDecoration(
//                     color: color.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(
//                       _getResponsiveSize(context, 8),
//                     ),
//                   ),
//                   child: Icon(
//                     icon,
//                     color: color,
//                     size: _getFontSize(context, 20),
//                   ),
//                 ),
//                 Spacer(),
//                 Text(
//                   growth,
//                   style: TextStyle(
//                     fontSize: _getFontSize(context, 12),
//                     color: Colors.green,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: _getResponsiveSize(context, 12)),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: _getFontSize(context, 12),
//                 color: Colors.grey[600],
//               ),
//             ),
//             SizedBox(height: _getResponsiveSize(context, 4)),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: _getFontSize(context, 18),
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildChartsSection(BuildContext context) {
//     return Column(
//       children: [
//         // Sales Chart
//         Expanded(
//           flex: 2,
//           child: Container(
//             padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(
//                 _getResponsiveSize(context, 12),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.05),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Sales Overview',
//                   style: TextStyle(
//                     fontSize: _getFontSize(context, 16),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: _getResponsiveSize(context, 16)),
//                 Expanded(
//                   child: Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey[300]!),
//                       borderRadius: BorderRadius.circular(
//                         _getResponsiveSize(context, 8),
//                       ),
//                     ),
//                     child: Center(
//                       child: Text(
//                         'Sales Chart\n(Chart implementation would go here)',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: _getFontSize(context, 14),
//                           color: Colors.grey,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         SizedBox(height: _getResponsiveSize(context, 16)),

//         // Additional Charts
//         Expanded(
//           flex: 1,
//           child: Row(
//             children: [
//               Expanded(
//                 child: Container(
//                   padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(
//                       _getResponsiveSize(context, 12),
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.05),
//                         blurRadius: 8,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'User Growth',
//                         style: TextStyle(
//                           fontSize: _getFontSize(context, 14),
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Spacer(),
//                       Center(
//                         child: Text(
//                           'Chart',
//                           style: TextStyle(
//                             fontSize: _getFontSize(context, 12),
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       Spacer(),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(width: _getResponsiveSize(context, 16)),
//               Expanded(
//                 child: Container(
//                   padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(
//                       _getResponsiveSize(context, 12),
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.05),
//                         blurRadius: 8,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Revenue Trends',
//                         style: TextStyle(
//                           fontSize: _getFontSize(context, 14),
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Spacer(),
//                       Center(
//                         child: Text(
//                           'Chart',
//                           style: TextStyle(
//                             fontSize: _getFontSize(context, 12),
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       Spacer(),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
// // class ReportsScreen extends StatefulWidget {
// //   @override
// //   _ReportsScreenState createState() => _ReportsScreenState();
// // }

// // class _ReportsScreenState extends State<ReportsScreen> {
// //   String selectedReportType = 'sales';
// //   DateTimeRange? dateRange;

// //   final List<Report> reports = [
// //     Report(
// //       id: '1',
// //       title: 'Monthly Sales Report',
// //       description:
// //           'Detailed analysis of sales performance for the current month',
// //       type: 'sales',
// //       generatedDate: DateTime(2024, 3, 1),
// //       data: {'total_sales': 45000, 'growth': 15, 'top_product': 'Teak Wood'},
// //     ),
// //     Report(
// //       id: '2',
// //       title: 'User Growth Analysis',
// //       description: 'Analysis of new user registrations and engagement',
// //       type: 'user',
// //       generatedDate: DateTime(2024, 3, 5),
// //       data: {'new_users': 234, 'growth': 8, 'active_users': 1234},
// //     ),
// //     Report(
// //       id: '3',
// //       title: 'Product Performance',
// //       description: 'Performance metrics for all products in catalog',
// //       type: 'product',
// //       generatedDate: DateTime(2024, 3, 10),
// //       data: {'total_products': 567, 'top_seller': 'Oak Wood', 'revenue': 25000},
// //     ),
// //     Report(
// //       id: '4',
// //       title: 'Revenue Analytics',
// //       description: 'Comprehensive revenue breakdown and trends',
// //       type: 'revenue',
// //       generatedDate: DateTime(2024, 3, 15),
// //       data: {'total_revenue': 85670, 'growth': 12, 'average_order': 245},
// //     ),
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: EdgeInsets.all(20.dp),
// //       color: Colors.grey[50],
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // Header
// //           Text(
// //             'Reports & Analytics',
// //             style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
// //           ),
// //           SizedBox(height: 20.dp),

// //           // Report Type Selector and Date Range
// //           _buildReportControls(),
// //           SizedBox(height: 20.dp),

// //           // Key Metrics
// //           _buildKeyMetrics(),
// //           SizedBox(height: 20.dp),

// //           // Charts and Reports Grid
// //           Expanded(
// //             child: Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 // Charts Section
// //                 Expanded(flex: 2, child: _buildChartsSection()),
// //                 SizedBox(width: 20.dp),

// //                 // Recent Reports
// //                 Expanded(flex: 1, child: _buildRecentReports()),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildReportControls() {
// //     return Container(
// //       padding: EdgeInsets.all(16.dp),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12.dp),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.05),
// //             blurRadius: 8,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       child: Row(
// //         children: [
// //           // Report Type
// //           Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 'Report Type',
// //                 style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
// //               ),
// //               SizedBox(height: 8.dp),
// //               Container(
// //                 padding: EdgeInsets.symmetric(horizontal: 12.dp),
// //                 decoration: BoxDecoration(
// //                   color: Colors.grey[50],
// //                   borderRadius: BorderRadius.circular(8.dp),
// //                   border: Border.all(color: Colors.grey[300]!),
// //                 ),
// //                 child: DropdownButton<String>(
// //                   value: selectedReportType,
// //                   onChanged: (value) =>
// //                       setState(() => selectedReportType = value!),
// //                   items: [
// //                     DropdownMenuItem(
// //                       value: 'sales',
// //                       child: Text(
// //                         'Sales Report',
// //                         style: TextStyle(fontSize: 12.sp),
// //                       ),
// //                     ),
// //                     DropdownMenuItem(
// //                       value: 'user',
// //                       child: Text(
// //                         'User Analytics',
// //                         style: TextStyle(fontSize: 12.sp),
// //                       ),
// //                     ),
// //                     DropdownMenuItem(
// //                       value: 'product',
// //                       child: Text(
// //                         'Product Performance',
// //                         style: TextStyle(fontSize: 12.sp),
// //                       ),
// //                     ),
// //                     DropdownMenuItem(
// //                       value: 'revenue',
// //                       child: Text(
// //                         'Revenue Analysis',
// //                         style: TextStyle(fontSize: 12.sp),
// //                       ),
// //                     ),
// //                   ],
// //                   underline: const SizedBox(),
// //                   icon: Icon(Icons.arrow_drop_down, size: 20.sp),
// //                 ),
// //               ),
// //             ],
// //           ),
// //           SizedBox(width: 20.dp),

// //           // Date Range
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   'Date Range',
// //                   style: TextStyle(
// //                     fontSize: 14.sp,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //                 SizedBox(height: 8.dp),
// //                 InkWell(
// //                   onTap: _selectDateRange,
// //                   child: Container(
// //                     height: 40.dp,
// //                     padding: EdgeInsets.symmetric(horizontal: 12.dp),
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey[50],
// //                       borderRadius: BorderRadius.circular(8.dp),
// //                       border: Border.all(color: Colors.grey[300]!),
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         Icon(
// //                           Icons.calendar_today,
// //                           size: 18.sp,
// //                           color: Colors.grey,
// //                         ),
// //                         SizedBox(width: 8.dp),
// //                         Text(
// //                           dateRange == null
// //                               ? 'Select Date Range'
// //                               : '${dateRange!.start.day}/${dateRange!.start.month}/${dateRange!.start.year} - ${dateRange!.end.day}/${dateRange!.end.month}/${dateRange!.end.year}',
// //                           style: TextStyle(fontSize: 12.sp),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           SizedBox(width: 20.dp),

// //           // Generate Report Button
// //           ElevatedButton.icon(
// //             onPressed: () {},
// //             icon: Icon(Icons.analytics, size: 18.sp),
// //             label: Text('Generate Report', style: TextStyle(fontSize: 14.sp)),
// //             style: ElevatedButton.styleFrom(
// //               padding: EdgeInsets.symmetric(horizontal: 20.dp, vertical: 12.dp),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildKeyMetrics() {
// //     return Row(
// //       children: [
// //         _buildMetricCard(
// //           'Total Revenue',
// //           '\$85,670',
// //           '+12%',
// //           Icons.attach_money,
// //           Colors.green,
// //         ),
// //         SizedBox(width: 12.dp),
// //         _buildMetricCard(
// //           'Total Orders',
// //           '1,234',
// //           '+8%',
// //           Icons.shopping_cart,
// //           Colors.blue,
// //         ),
// //         SizedBox(width: 12.dp),
// //         _buildMetricCard(
// //           'Active Users',
// //           '2,345',
// //           '+15%',
// //           Icons.people,
// //           Colors.orange,
// //         ),
// //         SizedBox(width: 12.dp),
// //         _buildMetricCard(
// //           'Products Sold',
// //           '567',
// //           '+5%',
// //           Icons.inventory_2,
// //           Colors.purple,
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildMetricCard(
// //     String title,
// //     String value,
// //     String growth,
// //     IconData icon,
// //     Color color,
// //   ) {
// //     return Expanded(
// //       child: Container(
// //         padding: EdgeInsets.all(16.dp),
// //         decoration: BoxDecoration(
// //           color: Colors.white,
// //           borderRadius: BorderRadius.circular(12.dp),
// //           boxShadow: [
// //             BoxShadow(
// //               color: Colors.black.withOpacity(0.05),
// //               blurRadius: 8,
// //               offset: const Offset(0, 2),
// //             ),
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Row(
// //               children: [
// //                 Container(
// //                   padding: EdgeInsets.all(8.dp),
// //                   decoration: BoxDecoration(
// //                     color: color.withOpacity(0.1),
// //                     borderRadius: BorderRadius.circular(8.dp),
// //                   ),
// //                   child: Icon(icon, color: color, size: 20.sp),
// //                 ),
// //                 Spacer(),
// //                 Text(
// //                   growth,
// //                   style: TextStyle(
// //                     fontSize: 12.sp,
// //                     color: Colors.green,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             SizedBox(height: 12.dp),
// //             Text(
// //               title,
// //               style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
// //             ),
// //             SizedBox(height: 4.dp),
// //             Text(
// //               value,
// //               style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildChartsSection() {
// //     return Column(
// //       children: [
// //         // Sales Chart
// //         Expanded(
// //           flex: 2,
// //           child: Container(
// //             padding: EdgeInsets.all(16.dp),
// //             decoration: BoxDecoration(
// //               color: Colors.white,
// //               borderRadius: BorderRadius.circular(12.dp),
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: Colors.black.withOpacity(0.05),
// //                   blurRadius: 8,
// //                   offset: const Offset(0, 2),
// //                 ),
// //               ],
// //             ),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   'Sales Overview',
// //                   style: TextStyle(
// //                     fontSize: 16.sp,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //                 SizedBox(height: 16.dp),
// //                 Expanded(
// //                   child: Container(
// //                     decoration: BoxDecoration(
// //                       border: Border.all(color: Colors.grey[300]!),
// //                       borderRadius: BorderRadius.circular(8.dp),
// //                     ),
// //                     child: Center(
// //                       child: Text(
// //                         'Sales Chart\n(Chart implementation would go here)',
// //                         textAlign: TextAlign.center,
// //                         style: TextStyle(fontSize: 14.sp, color: Colors.grey),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //         SizedBox(height: 16.dp),

// //         // Additional Charts
// //         Expanded(
// //           flex: 1,
// //           child: Row(
// //             children: [
// //               Expanded(
// //                 child: Container(
// //                   padding: EdgeInsets.all(16.dp),
// //                   decoration: BoxDecoration(
// //                     color: Colors.white,
// //                     borderRadius: BorderRadius.circular(12.dp),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.black.withOpacity(0.05),
// //                         blurRadius: 8,
// //                         offset: const Offset(0, 2),
// //                       ),
// //                     ],
// //                   ),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         'User Growth',
// //                         style: TextStyle(
// //                           fontSize: 14.sp,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                       Spacer(),
// //                       Center(
// //                         child: Text(
// //                           'Chart',
// //                           style: TextStyle(fontSize: 12.sp, color: Colors.grey),
// //                         ),
// //                       ),
// //                       Spacer(),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //               SizedBox(width: 16.dp),
// //               Expanded(
// //                 child: Container(
// //                   padding: EdgeInsets.all(16.dp),
// //                   decoration: BoxDecoration(
// //                     color: Colors.white,
// //                     borderRadius: BorderRadius.circular(12.dp),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.black.withOpacity(0.05),
// //                         blurRadius: 8,
// //                         offset: const Offset(0, 2),
// //                       ),
// //                     ],
// //                   ),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         'Product Performance',
// //                         style: TextStyle(
// //                           fontSize: 14.sp,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                       Spacer(),
// //                       Center(
// //                         child: Text(
// //                           'Chart',
// //                           style: TextStyle(fontSize: 12.sp, color: Colors.grey),
// //                         ),
// //                       ),
// //                       Spacer(),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildRecentReports() {
// //     return Container(
// //       padding: EdgeInsets.all(16.dp),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12.dp),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.05),
// //             blurRadius: 8,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text(
// //             'Recent Reports',
// //             style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
// //           ),
// //           SizedBox(height: 16.dp),
// //           Expanded(
// //             child: ListView.builder(
// //               itemCount: reports.length,
// //               itemBuilder: (context, index) {
// //                 final report = reports[index];
// //                 return Container(
// //                   margin: EdgeInsets.only(bottom: 12.dp),
// //                   padding: EdgeInsets.all(12.dp),
// //                   decoration: BoxDecoration(
// //                     color: Colors.grey[50],
// //                     borderRadius: BorderRadius.circular(8.dp),
// //                   ),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         report.title,
// //                         style: TextStyle(
// //                           fontSize: 14.sp,
// //                           fontWeight: FontWeight.w500,
// //                         ),
// //                       ),
// //                       SizedBox(height: 4.dp),
// //                       Text(
// //                         report.description,
// //                         style: TextStyle(
// //                           fontSize: 12.sp,
// //                           color: Colors.grey[600],
// //                         ),
// //                       ),
// //                       SizedBox(height: 8.dp),
// //                       Row(
// //                         children: [
// //                           Container(
// //                             padding: EdgeInsets.symmetric(
// //                               horizontal: 8.dp,
// //                               vertical: 2.dp,
// //                             ),
// //                             decoration: BoxDecoration(
// //                               color: _getReportColor(
// //                                 report.type,
// //                               ).withOpacity(0.1),
// //                               borderRadius: BorderRadius.circular(4.dp),
// //                             ),
// //                             child: Text(
// //                               report.type.toUpperCase(),
// //                               style: TextStyle(
// //                                 color: _getReportColor(report.type),
// //                                 fontSize: 10.sp,
// //                                 fontWeight: FontWeight.w500,
// //                               ),
// //                             ),
// //                           ),
// //                           Spacer(),
// //                           Text(
// //                             '${report.generatedDate.day}/${report.generatedDate.month}/${report.generatedDate.year}',
// //                             style: TextStyle(
// //                               fontSize: 10.sp,
// //                               color: Colors.grey,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 );
// //               },
// //             ),
// //           ),
// //           SizedBox(height: 16.dp),
// //           ElevatedButton.icon(
// //             onPressed: () {},
// //             icon: Icon(Icons.download, size: 16.sp),
// //             label: Text(
// //               'Download All Reports',
// //               style: TextStyle(fontSize: 12.sp),
// //             ),
// //             style: ElevatedButton.styleFrom(
// //               minimumSize: Size(double.infinity, 40.dp),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Color _getReportColor(String type) {
// //     switch (type) {
// //       case 'sales':
// //         return Colors.blue;
// //       case 'user':
// //         return Colors.green;
// //       case 'product':
// //         return Colors.orange;
// //       case 'revenue':
// //         return Colors.purple;
// //       default:
// //         return Colors.grey;
// //     }
// //   }

// //   Future<void> _selectDateRange() async {
// //     final DateTimeRange? picked = await showDateRangePicker(
// //       context: context,
// //       firstDate: DateTime(2023),
// //       lastDate: DateTime(2025),
// //       currentDate: DateTime.now(),
// //       saveText: 'Apply',
// //     );
// //     if (picked != null) {
// //       setState(() {
// //         dateRange = picked;
// //       });
// //     }
// //   }
// // }

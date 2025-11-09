import 'package:admin_wood_service/admin_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class ProductManagementScreen extends StatefulWidget {
  @override
  _ProductManagementScreenState createState() =>
      _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  List<Product> products = [
    Product(
      id: '1',
      name: 'Teak Wood Planks',
      description:
          'Premium grade A teak wood planks, perfect for furniture making',
      price: 120.0,
      category: 'Wood',
      sellerId: '2',
      sellerName: 'Sarah Johnson',
      images: [
        'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
      ],
      isActive: true,
      stock: 50,
      createdAt: DateTime(2024, 1, 15),
      rating: 4.8,
      reviewCount: 23,
    ),
    Product(
      id: '2',
      name: 'Oak Wood Sheets',
      description: 'High-quality oak wood sheets for construction',
      price: 85.0,
      category: 'Wood',
      sellerId: '4',
      sellerName: 'Emma Davis',
      images: [
        'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
      ],
      isActive: true,
      stock: 30,
      createdAt: DateTime(2024, 2, 10),
      rating: 4.6,
      reviewCount: 15,
    ),
    Product(
      id: '3',
      name: 'Pine Wood Beams',
      description: 'Strong pine wood beams for structural support',
      price: 65.0,
      category: 'Wood',
      sellerId: '6',
      sellerName: 'Lisa Anderson',
      images: [
        'https://images.unsplash.com/photo-1572981779307-38f8b0456222?w=400',
      ],
      isActive: false,
      stock: 0,
      createdAt: DateTime(2024, 1, 25),
      rating: 4.4,
      reviewCount: 8,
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

  List<Product> get filteredProducts {
    var filtered = products;

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (product) =>
                product.name.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                product.category.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                product.sellerName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    if (filter == 'Active') {
      filtered = filtered.where((product) => product.isActive).toList();
    } else if (filter == 'Inactive') {
      filtered = filtered.where((product) => !product.isActive).toList();
    } else if (filter == 'Out of Stock') {
      filtered = filtered.where((product) => product.stock == 0).toList();
    }

    return filtered;
  }

  void _toggleProductStatus(Product product) {
    setState(() {
      products = products.map((p) {
        if (p.id == product.id) {
          return Product(
            id: p.id,
            name: p.name,
            description: p.description,
            price: p.price,
            category: p.category,
            sellerId: p.sellerId,
            sellerName: p.sellerName,
            images: p.images,
            isActive: !p.isActive,
            stock: p.stock,
            createdAt: p.createdAt,
            rating: p.rating,
            reviewCount: p.reviewCount,
          );
        }
        return p;
      }).toList();
    });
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
                'Product Management',
                style: TextStyle(
                  fontSize: _getFontSize(context, 22),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.add, size: _getFontSize(context, 18)),
                label: Text(
                  'Add Product',
                  style: TextStyle(fontSize: _getFontSize(context, 14)),
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: _getResponsiveSize(context, 20),
                    vertical: _getResponsiveSize(context, 12),
                  ),
                ),
              ),
              SizedBox(width: _getResponsiveSize(context, 12)),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.download, size: _getFontSize(context, 18)),
                label: Text(
                  'Export',
                  style: TextStyle(fontSize: _getFontSize(context, 14)),
                ),
              ),
            ],
          ),
          SizedBox(height: _getResponsiveSize(context, 20)),

          // Statistics Cards
          _buildStatisticsCards(context),
          SizedBox(height: _getResponsiveSize(context, 20)),

          // Filters and Search
          _buildFiltersRow(context),
          SizedBox(height: _getResponsiveSize(context, 20)),

          // Products Table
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
              child: _buildProductsTable(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsCards(BuildContext context) {
    final totalProducts = products.length;
    final activeProducts = products.where((p) => p.isActive).length;
    final outOfStock = products.where((p) => p.stock == 0).length;
    final totalValue = products.fold(
      0.0,
      (sum, product) => sum + (product.price * product.stock),
    );

    return Row(
      children: [
        _buildStatCard(
          context,
          'Total Products',
          totalProducts.toString(),
          Icons.inventory_2,
          Colors.blue,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Active',
          activeProducts.toString(),
          Icons.check_circle,
          Colors.green,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Out of Stock',
          outOfStock.toString(),
          Icons.error,
          Colors.orange,
        ),
        SizedBox(width: _getResponsiveSize(context, 12)),
        _buildStatCard(
          context,
          'Total Value',
          '\$${totalValue.toStringAsFixed(0)}',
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
                        hintText: 'Search products...',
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
            children: ['All', 'Active', 'Inactive', 'Out of Stock']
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

  Widget _buildProductsTable(BuildContext context) {
    final displayProducts = filteredProducts;

    return displayProducts.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  size: _getFontSize(context, 50),
                  color: Colors.grey[300],
                ),
                SizedBox(height: _getResponsiveSize(context, 16)),
                Text(
                  'No products found',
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
                    'Product',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Category',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Price',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  numeric: true,
                ),
                DataColumn(
                  label: Text(
                    'Stock',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  numeric: true,
                ),
                DataColumn(
                  label: Text(
                    'Seller',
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
                    'Actions',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              rows: displayProducts
                  .map(
                    (product) => DataRow(
                      cells: [
                        DataCell(
                          Row(
                            children: [
                              Container(
                                width: _getResponsiveSize(context, 40),
                                height: _getResponsiveSize(context, 40),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    _getResponsiveSize(context, 6),
                                  ),
                                  image: DecorationImage(
                                    image: NetworkImage(product.images.first),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(width: _getResponsiveSize(context, 12)),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      product.name,
                                      style: TextStyle(
                                        fontSize: _getFontSize(context, 12),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      product.description.length > 50
                                          ? '${product.description.substring(0, 50)}...'
                                          : product.description,
                                      style: TextStyle(
                                        fontSize: _getFontSize(context, 10),
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        DataCell(
                          Text(
                            product.category,
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            product.stock.toString(),
                            style: TextStyle(
                              fontSize: _getFontSize(context, 12),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            product.sellerName,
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
                              color: product.isActive
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                _getResponsiveSize(context, 4),
                              ),
                            ),
                            child: Text(
                              product.isActive ? 'Active' : 'Inactive',
                              style: TextStyle(
                                color: product.isActive
                                    ? Colors.green
                                    : Colors.red,
                                fontSize: _getFontSize(context, 10),
                                fontWeight: FontWeight.w500,
                              ),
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
                                  product.isActive
                                      ? Icons.pause
                                      : Icons.play_arrow,
                                  size: _getFontSize(context, 16),
                                  color: product.isActive
                                      ? Colors.orange
                                      : Colors.green,
                                ),
                                onPressed: () => _toggleProductStatus(product),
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
// class ProductManagementScreen extends StatefulWidget {
//   @override
//   _ProductManagementScreenState createState() =>
//       _ProductManagementScreenState();
// }

// class _ProductManagementScreenState extends State<ProductManagementScreen> {
//   List<Product> products = [
//     Product(
//       id: '1',
//       name: 'Teak Wood Planks',
//       description:
//           'Premium grade A teak wood planks, perfect for furniture making',
//       price: 120.0,
//       category: 'Wood',
//       sellerId: '2',
//       sellerName: 'Sarah Johnson',
//       images: [
//         'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
//       ],
//       isActive: true,
//       stock: 50,
//       createdAt: DateTime(2024, 1, 15),
//       rating: 4.8,
//       reviewCount: 23,
//     ),
//     Product(
//       id: '2',
//       name: 'Oak Wood Sheets',
//       description: 'High-quality oak wood sheets for construction',
//       price: 85.0,
//       category: 'Wood',
//       sellerId: '4',
//       sellerName: 'Emma Davis',
//       images: [
//         'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
//       ],
//       isActive: true,
//       stock: 30,
//       createdAt: DateTime(2024, 2, 10),
//       rating: 4.6,
//       reviewCount: 15,
//     ),
//     Product(
//       id: '3',
//       name: 'Pine Wood Beams',
//       description: 'Strong pine wood beams for structural support',
//       price: 65.0,
//       category: 'Wood',
//       sellerId: '6',
//       sellerName: 'Lisa Anderson',
//       images: [
//         'https://images.unsplash.com/photo-1572981779307-38f8b0456222?w=400',
//       ],
//       isActive: false,
//       stock: 0,
//       createdAt: DateTime(2024, 1, 25),
//       rating: 4.4,
//       reviewCount: 8,
//     ),
//     Product(
//       id: '4',
//       name: 'Mahogany Blocks',
//       description: 'Luxury mahogany wood blocks for premium projects',
//       price: 200.0,
//       category: 'Wood',
//       sellerId: '8',
//       sellerName: 'Jennifer Taylor',
//       images: [
//         'https://images.unsplash.com/photo-1595428774223-ef52624120d2?w=400',
//       ],
//       isActive: true,
//       stock: 20,
//       createdAt: DateTime(2024, 3, 1),
//       rating: 4.9,
//       reviewCount: 12,
//     ),
//     Product(
//       id: '5',
//       name: 'Cedar Wood Panels',
//       description: 'Aromatic cedar wood panels for closets and storage',
//       price: 95.0,
//       category: 'Wood',
//       sellerId: '10',
//       sellerName: 'Amanda White',
//       images: [
//         'https://images.unsplash.com/photo-1599809275671-b5942cabc7a2?w=400',
//       ],
//       isActive: true,
//       stock: 40,
//       createdAt: DateTime(2024, 2, 18),
//       rating: 4.7,
//       reviewCount: 18,
//     ),
//   ];

//   String filter = 'All';
//   String searchQuery = '';

//   List<Product> get filteredProducts {
//     var filtered = products;

//     if (searchQuery.isNotEmpty) {
//       filtered = filtered
//           .where(
//             (product) =>
//                 product.name.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ) ||
//                 product.category.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ) ||
//                 product.sellerName.toLowerCase().contains(
//                   searchQuery.toLowerCase(),
//                 ),
//           )
//           .toList();
//     }

//     if (filter == 'Active') {
//       filtered = filtered.where((product) => product.isActive).toList();
//     } else if (filter == 'Inactive') {
//       filtered = filtered.where((product) => !product.isActive).toList();
//     } else if (filter == 'Out of Stock') {
//       filtered = filtered.where((product) => product.stock == 0).toList();
//     }

//     return filtered;
//   }

//   void _toggleProductStatus(Product product) {
//     setState(() {
//       products = products.map((p) {
//         if (p.id == product.id) {
//           return Product(
//             id: p.id,
//             name: p.name,
//             description: p.description,
//             price: p.price,
//             category: p.category,
//             sellerId: p.sellerId,
//             sellerName: p.sellerName,
//             images: p.images,
//             isActive: !p.isActive,
//             stock: p.stock,
//             createdAt: p.createdAt,
//             rating: p.rating,
//             reviewCount: p.reviewCount,
//           );
//         }
//         return p;
//       }).toList();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       color: Colors.grey[50],
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header with Actions
//           Row(
//             children: [
//               const Text(
//                 'Product Management',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const Spacer(),
//               ElevatedButton.icon(
//                 onPressed: () {},
//                 icon: const Icon(Icons.add),
//                 label: const Text('Add Product'),
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 20,
//                     vertical: 12,
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               OutlinedButton.icon(
//                 onPressed: () {},
//                 icon: const Icon(Icons.download),
//                 label: const Text('Export'),
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),

//           // Statistics Cards
//           _buildStatisticsCards(),
//           const SizedBox(height: 24),

//           // Filters and Search
//           _buildFiltersRow(),
//           const SizedBox(height: 24),

//           // Products Table
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: _buildProductsTable(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatisticsCards() {
//     final totalProducts = products.length;
//     final activeProducts = products.where((p) => p.isActive).length;
//     final outOfStock = products.where((p) => p.stock == 0).length;
//     final totalValue = products.fold(
//       0.0,
//       (sum, product) => sum + (product.price * product.stock),
//     );

//     return Row(
//       children: [
//         _buildStatCard(
//           'Total Products',
//           totalProducts.toString(),
//           Icons.inventory_2,
//           Colors.blue,
//         ),
//         const SizedBox(width: 16),
//         _buildStatCard(
//           'Active',
//           activeProducts.toString(),
//           Icons.check_circle,
//           Colors.green,
//         ),
//         const SizedBox(width: 16),
//         _buildStatCard(
//           'Out of Stock',
//           outOfStock.toString(),
//           Icons.error,
//           Colors.orange,
//         ),
//         const SizedBox(width: 16),
//         _buildStatCard(
//           'Total Value',
//           '\$${totalValue.toStringAsFixed(0)}',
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
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(icon, color: color, size: 24),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     value,
//                     style: const TextStyle(
//                       fontSize: 20,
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
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         children: [
//           // Search
//           Expanded(
//             child: Container(
//               height: 40,
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               decoration: BoxDecoration(
//                 color: Colors.grey[50],
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.grey[300]!),
//               ),
//               child: Row(
//                 children: [
//                   const Icon(Icons.search, color: Colors.grey, size: 20),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: TextField(
//                       onChanged: (value) => setState(() => searchQuery = value),
//                       decoration: const InputDecoration(
//                         hintText: 'Search products...',
//                         border: InputBorder.none,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(width: 16),

//           // Filter Chips
//           Wrap(
//             spacing: 8,
//             children: ['All', 'Active', 'Inactive', 'Out of Stock']
//                 .map(
//                   (type) => FilterChip(
//                     label: Text(type),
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

//   Widget _buildProductsTable() {
//     final displayProducts = filteredProducts;

//     return displayProducts.isEmpty
//         ? const Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.inventory_2_outlined, size: 60, color: Colors.grey),
//                 SizedBox(height: 16),
//                 Text(
//                   'No products found',
//                   style: TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//               ],
//             ),
//           )
//         : SingleChildScrollView(
//             child: DataTable(
//               columns: const [
//                 DataColumn(label: Text('Product')),
//                 DataColumn(label: Text('Category')),
//                 DataColumn(label: Text('Price'), numeric: true),
//                 DataColumn(label: Text('Stock'), numeric: true),
//                 DataColumn(label: Text('Seller')),
//                 DataColumn(label: Text('Status')),
//                 DataColumn(label: Text('Actions')),
//               ],
//               rows: displayProducts
//                   .map(
//                     (product) => DataRow(
//                       cells: [
//                         DataCell(
//                           Row(
//                             children: [
//                               Container(
//                                 width: 40,
//                                 height: 40,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(6),
//                                   image: DecorationImage(
//                                     image: NetworkImage(product.images.first),
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       product.name,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                     Text(
//                                       product.description.length > 50
//                                           ? '${product.description.substring(0, 50)}...'
//                                           : product.description,
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: Colors.grey[600],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         DataCell(Text(product.category)),
//                         DataCell(Text('\$${product.price.toStringAsFixed(2)}')),
//                         DataCell(Text(product.stock.toString())),
//                         DataCell(Text(product.sellerName)),
//                         DataCell(
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 4,
//                             ),
//                             decoration: BoxDecoration(
//                               color: product.isActive
//                                   ? Colors.green.withOpacity(0.1)
//                                   : Colors.red.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(4),
//                             ),
//                             child: Text(
//                               product.isActive ? 'Active' : 'Inactive',
//                               style: TextStyle(
//                                 color: product.isActive
//                                     ? Colors.green
//                                     : Colors.red,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           Row(
//                             children: [
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.visibility,
//                                   size: 18,
//                                   color: Colors.blue,
//                                 ),
//                                 onPressed: () {},
//                               ),
//                               IconButton(
//                                 icon: Icon(
//                                   product.isActive
//                                       ? Icons.pause
//                                       : Icons.play_arrow,
//                                   size: 18,
//                                   color: product.isActive
//                                       ? Colors.orange
//                                       : Colors.green,
//                                 ),
//                                 onPressed: () => _toggleProductStatus(product),
//                               ),
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.edit,
//                                   size: 18,
//                                   color: Colors.grey,
//                                 ),
//                                 onPressed: () {},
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

// admin_model.dart
class User {
  final String id;
  final String name;
  final String email;
  final String type; // 'Buyer' or 'Seller'
  final String avatar;
  final bool isBlocked;
  final DateTime joinDate;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.type,
    required this.avatar,
    required this.isBlocked,
    required this.joinDate,
  });
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String sellerId;
  final String sellerName;
  final List<String> images;
  final bool isActive;
  final int stock;
  final DateTime createdAt;
  final double rating;
  final int reviewCount;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.sellerId,
    required this.sellerName,
    required this.images,
    required this.isActive,
    required this.stock,
    required this.createdAt,
    this.rating = 0.0,
    this.reviewCount = 0,
  });
}

class Order {
  final String id;
  final String buyerId;
  final String buyerName;
  final String sellerId;
  final String sellerName;
  final List<OrderItem> items;
  final double totalAmount;
  final String
  status; // 'pending', 'confirmed', 'shipped', 'delivered', 'cancelled'
  final String paymentStatus; // 'pending', 'paid', 'failed', 'refunded'
  final DateTime orderDate;
  final DateTime? deliveryDate;
  final String shippingAddress;

  Order({
    required this.id,
    required this.buyerId,
    required this.buyerName,
    required this.sellerId,
    required this.sellerName,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.paymentStatus,
    required this.orderDate,
    this.deliveryDate,
    required this.shippingAddress,
  });
}

class OrderItem {
  final String productId;
  final String productName;
  final int quantity;
  final double price;
  final String image;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.image,
  });
}

class Payment {
  final String id;
  final String orderId;
  final String userId;
  final String userName;
  final double amount;
  final String paymentMethod;
  final String status; // 'success', 'failed', 'pending', 'refunded'
  final DateTime paymentDate;
  final String transactionId;

  Payment({
    required this.id,
    required this.orderId,
    required this.userId,
    required this.userName,
    required this.amount,
    required this.paymentMethod,
    required this.status,
    required this.paymentDate,
    required this.transactionId,
  });
}

class Report {
  final String id;
  final String title;
  final String description;
  final String type; // 'sales', 'user', 'product', 'revenue'
  final DateTime generatedDate;
  final Map<String, dynamic> data;

  Report({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.generatedDate,
    required this.data,
  });
}

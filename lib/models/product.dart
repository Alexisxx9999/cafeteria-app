class Product {
  int? id;
  String name;
  String category;
  double price;
  bool isActive;
  String syncStatus;
  String? userId;

  Product({
    this.id,
    required this.name,
    required this.category,
    required this.price,
    this.isActive = true,
    this.syncStatus = 'PENDIENTE',
    this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'is_active': isActive ? 1 : 0,
      'sync_status': syncStatus,
      'user_id': userId,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      price: map['price'],
      isActive: map['is_active'] == 1,
      syncStatus: map['sync_status'],
      userId: map['user_id'],
    );
  }
}

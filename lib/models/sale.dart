class Sale {
  int? id;
  int productId;
  int quantity;
  double total;
  DateTime date;
  String? userId;
  String syncStatus;

  Sale({
    this.id,
    required this.productId,
    required this.quantity,
    required this.total,
    required this.date,
    this.userId,
    this.syncStatus = 'PENDIENTE',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_id': productId,
      'quantity': quantity,
      'total': total,
      'date': date.toIso8601String(),
      'user_id': userId,
      'sync_status': syncStatus,
    };
  }

  factory Sale.fromMap(Map<String, dynamic> map) {
    return Sale(
      id: map['id'],
      productId: map['product_id'],
      quantity: map['quantity'],
      total: map['total'],
      date: DateTime.parse(map['date']),
      userId: map['user_id'],
      syncStatus: map['sync_status'],
    );
  }
}

class Supply {
  int? id;
  String description;
  double quantity;
  String unit;
  double cost;
  DateTime date;
  String? userId;
  String syncStatus;

  Supply({
    this.id,
    required this.description,
    required this.quantity,
    required this.unit,
    required this.cost,
    required this.date,
    this.userId,
    this.syncStatus = 'PENDIENTE',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'description': description,
      'quantity': quantity,
      'unit': unit,
      'cost': cost,
      'date': date.toIso8601String(),
      'user_id': userId,
      'sync_status': syncStatus,
    };
  }

  factory Supply.fromMap(Map<String, dynamic> map) {
    return Supply(
      id: map['id'],
      description: map['description'],
      quantity: map['quantity'],
      unit: map['unit'],
      cost: map['cost'],
      date: DateTime.parse(map['date']),
      userId: map['user_id'],
      syncStatus: map['sync_status'],
    );
  }
}

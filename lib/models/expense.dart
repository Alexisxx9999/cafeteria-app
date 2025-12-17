class Expense {
  int? id;
  String description;
  double amount;
  String category;
  DateTime date;
  String? userId;
  String syncStatus;

  Expense({
    this.id,
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
    this.userId,
    this.syncStatus = 'PENDIENTE',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'description': description,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
      'user_id': userId,
      'sync_status': syncStatus,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      description: map['description'],
      amount: map['amount'],
      category: map['category'],
      date: DateTime.parse(map['date']),
      userId: map['user_id'],
      syncStatus: map['sync_status'],
    );
  }
}

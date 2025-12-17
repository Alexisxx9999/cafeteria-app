import '../database/database_helper.dart';
import '../models/expense.dart';

abstract class ExpenseRepository {
  Future<List<Expense>> getExpenses();
  Future<int> addExpense(Expense expense);
  Future<int> updateExpense(Expense expense);
  Future<int> deleteExpense(int id);
}

class ExpenseRepositoryImpl implements ExpenseRepository {
  final DatabaseHelper dbHelper;

  ExpenseRepositoryImpl(this.dbHelper);

  @override
  Future<List<Expense>> getExpenses() async {
    final maps = await dbHelper.getExpenses();
    return maps.map((map) => Expense.fromMap(map)).toList();
  }

  @override
  Future<int> addExpense(Expense expense) async {
    return await dbHelper.insertExpense(expense.toMap());
  }

  @override
  Future<int> updateExpense(Expense expense) async {
    return await dbHelper.updateExpense(expense.id!, expense.toMap());
  }

  @override
  Future<int> deleteExpense(int id) async {
    return await dbHelper.deleteExpense(id);
  }
}

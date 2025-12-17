import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../database/database_helper.dart';
import '../repositories/product_repository.dart';
import '../repositories/sale_repository.dart';
import '../repositories/expense_repository.dart';
import '../repositories/supply_repository.dart';

List<SingleChildWidget> providers = [
  Provider<DatabaseHelper>(
    create: (_) => DatabaseHelper(),
  ),
  ProxyProvider<DatabaseHelper, ProductRepository>(
    update: (_, dbHelper, __) => ProductRepositoryImpl(dbHelper),
  ),
  ProxyProvider<DatabaseHelper, SaleRepository>(
    update: (_, dbHelper, __) => SaleRepositoryImpl(dbHelper),
  ),
  ProxyProvider<DatabaseHelper, ExpenseRepository>(
    update: (_, dbHelper, __) => ExpenseRepositoryImpl(dbHelper),
  ),
  ProxyProvider<DatabaseHelper, SupplyRepository>(
    update: (_, dbHelper, __) => SupplyRepositoryImpl(dbHelper),
  ),
];

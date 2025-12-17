import '../database/database_helper.dart';
import '../models/sale.dart';

abstract class SaleRepository {
  Future<List<Sale>> getSales();
  Future<int> addSale(Sale sale);
}

class SaleRepositoryImpl implements SaleRepository {
  final DatabaseHelper dbHelper;

  SaleRepositoryImpl(this.dbHelper);

  @override
  Future<List<Sale>> getSales() async {
    final maps = await dbHelper.getSales();
    return maps.map((map) => Sale.fromMap(map)).toList();
  }

  @override
  Future<int> addSale(Sale sale) async {
    return await dbHelper.insertSale(sale.toMap());
  }
}

import '../database/database_helper.dart';
import '../models/supply.dart';

abstract class SupplyRepository {
  Future<List<Supply>> getSupplies();
  Future<int> addSupply(Supply supply);
  Future<int> updateSupply(Supply supply);
  Future<int> deleteSupply(int id);
}

class SupplyRepositoryImpl implements SupplyRepository {
  final DatabaseHelper dbHelper;

  SupplyRepositoryImpl(this.dbHelper);

  @override
  Future<List<Supply>> getSupplies() async {
    final maps = await dbHelper.getSupplies();
    return maps.map((map) => Supply.fromMap(map)).toList();
  }

  @override
  Future<int> addSupply(Supply supply) async {
    return await dbHelper.insertSupply(supply.toMap());
  }

  @override
  Future<int> updateSupply(Supply supply) async {
    return await dbHelper.updateSupply(supply.id!, supply.toMap());
  }

  @override
  Future<int> deleteSupply(int id) async {
    return await dbHelper.deleteSupply(id);
  }
}

import '../database/database_helper.dart';
import '../models/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<int> addProduct(Product product);
  Future<int> updateProduct(Product product);
  Future<int> deleteProduct(int id);
}

class ProductRepositoryImpl implements ProductRepository {
  final DatabaseHelper dbHelper;

  ProductRepositoryImpl(this.dbHelper);

  @override
  Future<List<Product>> getProducts() async {
    final maps = await dbHelper.getProducts();
    return maps.map((map) => Product.fromMap(map)).toList();
  }

  @override
  Future<int> addProduct(Product product) async {
    return await dbHelper.insertProduct(product.toMap());
  }

  @override
  Future<int> updateProduct(Product product) async {
    return await dbHelper.updateProduct(product.id!, product.toMap());
  }

  @override
  Future<int> deleteProduct(int id) async {
    return await dbHelper.deleteProduct(id);
  }
}

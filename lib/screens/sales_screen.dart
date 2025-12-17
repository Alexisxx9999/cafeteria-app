import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/sale.dart';
import '../repositories/product_repository.dart';
import '../repositories/sale_repository.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  List<Product> products = [];
  Map<int, int> cart = {}; // productId -> quantity
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final productRepo = context.read<ProductRepository>();
    final loadedProducts = await productRepo.getProducts();
    setState(() {
      products = loadedProducts;
      isLoading = false;
    });
  }

  void _addToCart(int productId) {
    setState(() {
      cart[productId] = (cart[productId] ?? 0) + 1;
    });
  }

  void _removeFromCart(int productId) {
    setState(() {
      if (cart[productId] != null && cart[productId]! > 0) {
        cart[productId] = cart[productId]! - 1;
        if (cart[productId] == 0) {
          cart.remove(productId);
        }
      }
    });
  }

  double _calculateTotal() {
    double total = 0;
    cart.forEach((productId, quantity) {
      final product = products.firstWhere((p) => p.id == productId);
      total += product.price * quantity;
    });
    return total;
  }

  Future<void> _saveSale() async {
    if (cart.isEmpty) return;

    final saleRepo = context.read<SaleRepository>();
    for (final entry in cart.entries) {
      final product = products.firstWhere((p) => p.id == entry.key);
      final sale = Sale(
        productId: entry.key,
        quantity: entry.value,
        total: product.price * entry.value,
        date: DateTime.now(),
        userId: 'current_user', //
      );
      await saleRepo.addSale(sale);
    }

    setState(() {
      cart.clear();
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Venta guardada')));
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Ventas')),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final quantity = cart[product.id] ?? 0;
                return Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: Text(
                            product.name,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ),
                      Text('\$${product.price.toStringAsFixed(2)}'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => _removeFromCart(product.id!),
                          ),
                          Text('$quantity'),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => _addToCart(product.id!),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: \$${_calculateTotal().toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                ElevatedButton(
                  onPressed: cart.isEmpty ? null : _saveSale,
                  child: const Text('Guardar Venta'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

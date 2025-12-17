import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/supply.dart';
import '../repositories/supply_repository.dart';

class SuppliesScreen extends StatefulWidget {
  const SuppliesScreen({super.key});

  @override
  State<SuppliesScreen> createState() => _SuppliesScreenState();
}

class _SuppliesScreenState extends State<SuppliesScreen> {
  List<Supply> supplies = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSupplies();
  }

  Future<void> _loadSupplies() async {
    final supplyRepo = context.read<SupplyRepository>();
    final loadedSupplies = await supplyRepo.getSupplies();
    setState(() {
      supplies = loadedSupplies;
      isLoading = false;
    });
  }

  Future<void> _addSupply() async {
    final result = await showDialog<Supply>(
      context: context,
      builder: (context) => const SupplyDialog(),
    );
    if (result != null) {
      final supplyRepo = context.read<SupplyRepository>();
      await supplyRepo.addSupply(result);
      _loadSupplies();
    }
  }

  Future<void> _editSupply(Supply supply) async {
    final result = await showDialog<Supply>(
      context: context,
      builder: (context) => SupplyDialog(supply: supply),
    );
    if (result != null) {
      final supplyRepo = context.read<SupplyRepository>();
      await supplyRepo.updateSupply(result);
      _loadSupplies();
    }
  }

  Future<void> _deleteSupply(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar insumo'),
        content: const Text('¿Estás seguro de eliminar este insumo?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      final supplyRepo = context.read<SupplyRepository>();
      await supplyRepo.deleteSupply(id);
      _loadSupplies();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Insumos')),
      body: supplies.isEmpty
          ? const Center(child: Text('No hay insumos registrados'))
          : ListView.builder(
              itemCount: supplies.length,
              itemBuilder: (context, index) {
                final supply = supplies[index];
                return ListTile(
                  title: Text(supply.description),
                  subtitle: Text(
                    '${supply.quantity} ${supply.unit} - ${supply.date.toLocal()}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('\$${supply.cost.toStringAsFixed(2)}'),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _editSupply(supply),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteSupply(supply.id!),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addSupply,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class SupplyDialog extends StatefulWidget {
  const SupplyDialog({super.key, this.supply});

  final Supply? supply;

  @override
  State<SupplyDialog> createState() => _SupplyDialogState();
}

class _SupplyDialogState extends State<SupplyDialog> {
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController();
  final _unitController = TextEditingController();
  final _costController = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.supply != null) {
      _descriptionController.text = widget.supply!.description;
      _quantityController.text = widget.supply!.quantity.toString();
      _unitController.text = widget.supply!.unit;
      _costController.text = widget.supply!.cost.toString();
      _date = widget.supply!.date;
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _quantityController.dispose();
    _unitController.dispose();
    _costController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.supply == null ? 'Agregar Insumo' : 'Editar Insumo'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _descriptionController,
            decoration: const InputDecoration(labelText: 'Descripción'),
          ),
          TextField(
            controller: _quantityController,
            decoration: const InputDecoration(labelText: 'Cantidad'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _unitController,
            decoration: const InputDecoration(labelText: 'Unidad'),
          ),
          TextField(
            controller: _costController,
            decoration: const InputDecoration(labelText: 'Costo'),
            keyboardType: TextInputType.number,
          ),
          Row(
            children: [
              Text('Fecha: ${_date.toLocal().toString().split(' ')[0]}'),
              IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _date,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) {
                    setState(() => _date = picked);
                  }
                },
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () {
            final supply = Supply(
              id: widget.supply?.id,
              description: _descriptionController.text,
              quantity: double.parse(_quantityController.text),
              unit: _unitController.text,
              cost: double.parse(_costController.text),
              date: _date,
              userId: 'current_user', // TODO
            );
            Navigator.of(context).pop(supply);
          },
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import 'products_page.dart';

class AddMultipleProductsPage extends StatefulWidget {
  const AddMultipleProductsPage({super.key});

  @override
  State<AddMultipleProductsPage> createState() =>
      _AddMultipleProductsPageState();
}

class _AddMultipleProductsPageState extends State<AddMultipleProductsPage> {
  final List<_ProductFormRow> _rows = [
    _ProductFormRow(),
  ];

  void _addRow() {
    setState(() {
      _rows.add(_ProductFormRow());
    });
  }

  void _removeRow(int index) {
    if (_rows.length == 1) return;
    setState(() {
      _rows.removeAt(index);
    });
  }

  void _save() {
    final created = <ProductItem>[];
    for (final row in _rows) {
      final name = row.nameController.text.trim();
      final priceText = row.priceController.text.trim();
      final stockText = row.stockController.text.trim();

      if (name.isEmpty ||
          priceText.isEmpty ||
          stockText.isEmpty ||
          int.tryParse(priceText) == null ||
          int.tryParse(stockText) == null) {
        continue;
      }

      created.add(
        ProductItem(
          id: 'SP${DateTime.now().millisecondsSinceEpoch}${created.length}',
          name: name,
          price: int.parse(priceText),
          stock: int.parse(stockText),
        ),
      );
    }

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is AddMultipleProductsArgs && created.isNotEmpty) {
      args.onCreated(created);
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.addMultipleProducts),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nhập nhanh nhiều sản phẩm cùng lúc',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: _rows.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return _ProductRowCard(
                      index: index,
                      row: _rows[index],
                      onRemove: () => _removeRow(index),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: _addRow,
                    icon: const Icon(Icons.add),
                    label: const Text('Thêm dòng'),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: _save,
                    child: const Text(AppStrings.save),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductFormRow {
  _ProductFormRow()
      : nameController = TextEditingController(),
        priceController = TextEditingController(),
        stockController = TextEditingController();

  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController stockController;
}

class _ProductRowCard extends StatelessWidget {
  const _ProductRowCard({
    required this.index,
    required this.row,
    required this.onRemove,
  });

  final int index;
  final _ProductFormRow row;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'Sản phẩm ${index + 1}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onRemove,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: row.nameController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.productName,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: row.priceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Giá',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: row.stockController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Tồn',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}





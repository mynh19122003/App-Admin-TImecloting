import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.orders,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Quản lý và theo dõi trạng thái đơn hàng',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                hintText: AppStrings.search,
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: _OrdersTable(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrdersTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final headerStyle = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w600,
      color: AppColors.textSecondary,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 600;

        if (isCompact) {
          return ListView.separated(
            itemCount: 12,
            separatorBuilder: (_, __) => const Divider(
              height: 16,
              color: AppColors.border,
            ),
            itemBuilder: (context, index) {
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                title: Text(
                  'Đơn #DH102${index + 1}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  'Khách hàng ${index + 1} • 3 sản phẩm',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${(420 + index * 20) * 1000}₫',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.primaryYellow,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    _StatusChip(statusIndex: index % 3),
                  ],
                ),
              );
            },
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingTextStyle: headerStyle,
            columns: const [
              DataColumn(label: Text('Mã đơn')),
              DataColumn(label: Text('Khách hàng')),
              DataColumn(label: Text('Ngày tạo')),
              DataColumn(label: Text('Tổng tiền')),
              DataColumn(label: Text('Trạng thái')),
              DataColumn(label: Text('')),
            ],
            rows: List.generate(12, (index) {
              final amount = '${(420 + index * 20) * 1000}₫';
              return DataRow(
                cells: [
                  DataCell(Text('#DH102${index + 1}')),
                  DataCell(Text('Khách hàng ${index + 1}')),
                  const DataCell(Text('01/12/2025')),
                  DataCell(
                    Text(
                      amount,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.primaryYellow,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  DataCell(_StatusChip(statusIndex: index % 3)),
                  DataCell(
                    IconButton(
                      icon: const Icon(Icons.more_horiz),
                      onPressed: () {},
                    ),
                  ),
                ],
              );
            }),
          ),
        );
      },
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.statusIndex});

  final int statusIndex;

  @override
  Widget build(BuildContext context) {
    late String label;
    late Color color;

    switch (statusIndex) {
      case 0:
        label = 'Chờ xử lý';
        color = Colors.orangeAccent;
        break;
      case 1:
        label = 'Đã giao';
        color = Colors.greenAccent;
        break;
      default:
        label = 'Đã huỷ';
        color = AppColors.primaryRed;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: color.withOpacity(0.14),
        border: Border.all(color: color.withOpacity(0.7)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}





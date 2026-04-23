import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/export.dart';
import '../models/export.dart';
import '../widgets/export.dart';

class TransactionListScreen extends StatefulWidget {
  const TransactionListScreen({super.key});

  @override
  State<TransactionListScreen> createState() => _TransactionListScreenState();
}

class _TransactionListScreenState extends State<TransactionListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterOptions,
          ),
        ],
      ),
      body: Consumer<FinanceProvider>(
        builder: (context, provider, _) {
          final transactions = provider.transactions;

          if (transactions.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No transactions found',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: transactions.length,
            itemBuilder: (context, index) {
              final transaction = transactions[index];
              final category = Category.getCategoryByName(
                transaction.category,
                transaction.type == TransactionType.income,
              );

              return TransactionCard(
                title: transaction.title,
                amount: transaction.amount,
                category: transaction.category,
                dateTime: transaction.dateTime,
                icon: category.icon,
                color: category.color,
                onTap: () => Navigator.of(context).pushNamed(
                  '/transaction-detail',
                  arguments: transaction,
                ),
                onDelete: () => _deleteTransaction(context, transaction.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/add-transaction'),
        label: const Text('Add Transaction'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Consumer<FinanceProvider>(
        builder: (context, provider, _) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Filter by Type',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('All'),
                    selected: provider.typeFilter == null,
                    onSelected: (_) {
                      provider.setTypeFilter(null);
                      Navigator.pop(context);
                    },
                  ),
                  FilterChip(
                    label: const Text('Income'),
                    selected: provider.typeFilter == TransactionType.income,
                    onSelected: (_) {
                      provider.setTypeFilter(TransactionType.income);
                      Navigator.pop(context);
                    },
                  ),
                  FilterChip(
                    label: const Text('Expense'),
                    selected: provider.typeFilter == TransactionType.expense,
                    onSelected: (_) {
                      provider.setTypeFilter(TransactionType.expense);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  provider.clearFilters();
                  Navigator.pop(context);
                },
                child: const Text('Clear Filters'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _deleteTransaction(BuildContext context, String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Transaction'),
        content: const Text('Are you sure you want to delete this transaction?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      await context.read<FinanceProvider>().deleteTransaction(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Transaction deleted')),
        );
      }
    }
  }
}

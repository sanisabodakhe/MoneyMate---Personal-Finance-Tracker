import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/export.dart';
import '../models/export.dart';
import '../widgets/export.dart';
import '../utils/formatter_util.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<FinanceProvider>().refreshTransactions();
      context.read<BudgetProvider>().refreshBudgets();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.of(context).pushNamed('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMonthSelector(context),
            const SizedBox(height: 20),
            _buildSummaryCards(context),
            const SizedBox(height: 24),
            _buildBudgetWarnings(context),
            const SizedBox(height: 24),
            _buildChartsSection(context),
            const SizedBox(height: 24),
            _buildRecentTransactions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthSelector(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, provider, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                final newMonth = DateTime(
                  provider.selectedMonth.year,
                  provider.selectedMonth.month - 1,
                );
                provider.setSelectedMonth(newMonth);
              },
            ),
            Text(
              FormatterUtil.formatMonthYear(provider.selectedMonth),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: () {
                final newMonth = DateTime(
                  provider.selectedMonth.year,
                  provider.selectedMonth.month + 1,
                );
                provider.setSelectedMonth(newMonth);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryCards(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, provider, _) {
        return Row(
          children: [
            Expanded(
              child: SummaryCard(
                title: 'Income',
                amount: provider.totalIncome,
                color: Colors.green,
                icon: Icons.trending_up,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryCard(
                title: 'Expense',
                amount: provider.totalExpense,
                color: Colors.red,
                icon: Icons.trending_down,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBalanceCard(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, provider, _) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Balance',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  FormatterUtil.formatCurrency(provider.balance),
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: provider.balance >= 0 ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBudgetWarnings(BuildContext context) {
    return Consumer<BudgetProvider>(
      builder: (context, budgetProvider, _) {
        final exceeded = budgetProvider.getExceededBudgets();
        
        if (exceeded.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Budget Alerts',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: exceeded.length,
              itemBuilder: (context, index) {
                final budget = exceeded[index];
                return Card(
                  color: Colors.red.withOpacity(0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.warning, color: Colors.red),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${budget.category} budget exceeded',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                'Spent ${FormatterUtil.formatCurrency(budget.spent)} of ${FormatterUtil.formatCurrency(budget.limit)}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildChartsSection(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, provider, _) {
        final expenses = provider.getExpensesByCategory();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Expense Breakdown',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (expenses.isNotEmpty)
              SizedBox(
                height: 250,
                child: ExpensePieChart(expenses: expenses),
              )
            else
              Center(
                child: Text(
                  'No expenses this month',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            const SizedBox(height: 16),
            _buildCategoryBreakdown(context, expenses),
          ],
        );
      },
    );
  }

  Widget _buildCategoryBreakdown(BuildContext context, Map<String, double> expenses) {
    if (expenses.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'By Category',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: expenses.length,
          itemBuilder: (context, index) {
            final category = expenses.keys.toList()[index];
            final amount = expenses[category]!;
            final categoryObj = Category.getCategoryByName(category, false);

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: categoryObj.color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(categoryObj.icon, color: categoryObj.color, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(category),
                  ),
                  Text(
                    FormatterUtil.formatCurrency(amount),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentTransactions(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, provider, _) {
        final transactions = provider.transactions.take(5).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Transactions',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pushNamed('/transactions'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (transactions.isEmpty)
              Center(
                child: Text(
                  'No transactions',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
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
                  );
                },
              ),
          ],
        );
      },
    );
  }
}

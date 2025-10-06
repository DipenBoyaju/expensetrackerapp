import 'package:flutter/material.dart';
import '../../data/repository/expense_repository.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final repo = expenseRepo;

  @override
  Widget build(BuildContext context) {
    final totalExpense = repo.gettotal();
    final totalCategories = repo.getCategories().length;
    final recent = repo.getRecent(5);

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Expense',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Rs. ${totalExpense.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Chip(label: Text('$totalCategories categories')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Recent',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ...recent.isEmpty
                ? [const Text("No recent expenses. \nTap + to add one.")]
                : recent.map(
                    (e) => Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(e.category[0].toUpperCase()),
                        ),
                        title: Text(e.title),
                        subtitle: Text(
                          '${e.category} • ${e.date.day}/${e.date.month}/${e.date.year}',
                        ),
                        trailing: Text('Rs.${e.amount.toStringAsFixed(2)}'),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

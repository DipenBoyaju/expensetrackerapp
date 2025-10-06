import 'package:flutter/material.dart';
import '../../data/repository/expense_repository.dart';
import '../../data/models/expense_model.dart';
import 'edit_expense_screen.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final repo = expenseRepo;
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    List<Expense> expenses = repo.getAll();
    if (selectedCategory != null) {
      expenses = expenses.where((e) => e.category == selectedCategory).toList();
    }

    void _editExpense(Expense e) async {
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => EditExpenseScreen(expense: e)),
      );

      if (result == true) {
        setState(() {});
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Expenses'),
        actions: [
          DropdownButton<String>(
            value: selectedCategory,
            hint: const Text('Filter'),
            onChanged: (value) {
              setState(() {
                selectedCategory = value;
              });
            },
            items: [
              const DropdownMenuItem<String>(value: null, child: Text('All')),
              ...repo.getCategories().map(
                (c) => DropdownMenuItem<String>(value: c, child: Text(c)),
              ),
            ],
          ),
        ],
      ),
      body: expenses.isEmpty
          ? const Center(child: Text("No expenses yet."))
          : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final e = expenses[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    onTap: () => _editExpense(e),
                    leading: CircleAvatar(
                      child: Text(e.category[0].toUpperCase()),
                    ),
                    title: Text(e.title),
                    subtitle: Text(
                      '${e.category} • ${e.date.day}/${e.date.month}/${e.date.year}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Rs.${e.amount.toStringAsFixed(2)}'),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              repo.removeExpense(e);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

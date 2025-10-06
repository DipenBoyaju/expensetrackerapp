import '../models/expense_model.dart';

final ExpenseRepository expenseRepo = ExpenseRepository();

class ExpenseRepository {
  static final ExpenseRepository _instance = ExpenseRepository._internal();
  factory ExpenseRepository() => _instance;
  ExpenseRepository._internal();

  final List<Expense> _expenses = [];

  List<Expense> getAll() => _expenses;

  void addExpense(Expense expense) {
    _expenses.insert(0, expense);
  }

  void removeExpense(Expense expense) {
    _expenses.remove(expense);
  }

  List<String> getCategories() {
    return _expenses.map((e) => e.category).toSet().toList();
  }

  double gettotal() {
    return _expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  List<Expense> getRecent(int count) {
    return _expenses.take(count).toList();
  }

  void updateExpense(Expense oldExpense, Expense newExpense) {
    final index = _expenses.indexOf(oldExpense);
    if (index != -1) {
      _expenses[index] = newExpense;
    }
  }
}

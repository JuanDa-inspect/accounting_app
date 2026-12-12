import './expense.dart';

class Expenses {
  final List<Expense> data;
  final int firstDebt;
  final int lastDebt;

  const Expenses({
    required this.data,
    required this.firstDebt,
    required this.lastDebt,
  });
}

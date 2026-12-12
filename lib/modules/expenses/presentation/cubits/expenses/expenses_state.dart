part of 'expenses_cubit.dart';

class ExpensesState extends Equatable {
  final Expense expenseSelected;
  final List<Expense> expenses;
  final int debtFirstFortnight;
  final int debtLastFortnight;
  final bool isLoading;

  const ExpensesState({
    this.expenseSelected = const Expense(
      id: 0,
      concept: "",
      amount: 0,
      numberFortnight: 0,
      isFixed: false,
    ),
    this.expenses = const [],
    this.debtFirstFortnight = 0,
    this.debtLastFortnight = 0,
    this.isLoading = false,
  });

  ExpensesState copyWith({
    Expense? expenseSelected,
    List<Expense>? expenses,
    int? debtFirstFortnight,
    int? debtLastFortnight,
    bool? isLoading,
  }) {
    return ExpensesState(
      expenseSelected: expenseSelected ?? this.expenseSelected,
      expenses: expenses ?? this.expenses,
      debtFirstFortnight: debtFirstFortnight ?? this.debtFirstFortnight,
      debtLastFortnight: debtLastFortnight ?? this.debtLastFortnight,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object> get props => [
        expenseSelected,
        expenses,
        debtFirstFortnight,
        debtLastFortnight,
        isLoading,
      ];
}

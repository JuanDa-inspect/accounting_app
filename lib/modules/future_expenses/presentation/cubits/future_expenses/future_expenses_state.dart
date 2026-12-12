part of 'future_expenses_cubit.dart';

class FutureExpensesState extends Equatable {
  final FutureExpense futureExpenseSelected;
  final List<FutureExpense> futureExpenses;
  final int totalDebt;
  final bool isLoading;

  const FutureExpensesState({
    this.futureExpenseSelected = const FutureExpense(
      id: 0,
      concept: "",
      amount: 0,
    ),
    this.futureExpenses = const [],
    this.totalDebt = 0,
    this.isLoading = false,
  });

  FutureExpensesState copyWith({
    FutureExpense? futureExpenseSelected,
    List<FutureExpense>? futureExpenses,
    int? totalDebt,
    bool? isLoading,
  }) {
    return FutureExpensesState(
      futureExpenseSelected:
          futureExpenseSelected ?? this.futureExpenseSelected,
      futureExpenses: futureExpenses ?? this.futureExpenses,
      totalDebt: totalDebt ?? this.totalDebt,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [
        futureExpenseSelected,
        futureExpenses,
        totalDebt,
        isLoading,
      ];
}

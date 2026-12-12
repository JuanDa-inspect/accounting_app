part of 'debts_cubit.dart';

class DebtsState extends Equatable {
  final Debt debtSelected;
  final List<Debt> debts;
  final int totalDebt;
  final int totalOutstandingDebt;
  final bool isLoading;

  const DebtsState({
    this.debtSelected = const Debt(
      id: 0,
      concept: "",
      amount: 0,
      isMine: false,
    ),
    this.debts = const [],
    this.totalDebt = 0,
    this.totalOutstandingDebt = 0,
    this.isLoading = false,
  });

  DebtsState copyWith({
    Debt? debtSelected,
    List<Debt>? debts,
    int? totalDebt,
    int? totalOutstandingDebt,
    bool? isLoading,
  }) {
    return DebtsState(
      debtSelected: debtSelected ?? this.debtSelected,
      debts: debts ?? this.debts,
      totalDebt: totalDebt ?? this.totalDebt,
      totalOutstandingDebt: totalOutstandingDebt ?? this.totalOutstandingDebt,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object> get props => [
        debtSelected,
        debts,
        totalDebt,
        totalOutstandingDebt,
        isLoading,
      ];
}

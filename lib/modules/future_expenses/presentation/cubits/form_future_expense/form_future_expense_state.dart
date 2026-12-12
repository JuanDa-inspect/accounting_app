part of 'form_future_expense_cubit.dart';

class FormFutureExpenseState extends Equatable {
  final String id;
  final String concept;
  final String amount;
  final String numberFortnight;
  final String isFixed;

  const FormFutureExpenseState({
    this.id = "",
    this.concept = "",
    this.amount = "",
    this.numberFortnight = "1",
    this.isFixed = "true",
  });

  FormFutureExpenseState copyWith({
    String? id,
    String? concept,
    String? amount,
    String? numberFortnight,
    String? isFixed,
  }) {
    return FormFutureExpenseState(
      id: id ?? this.id,
      concept: concept ?? this.concept,
      amount: amount ?? this.amount,
      numberFortnight: numberFortnight ?? this.numberFortnight,
      isFixed: isFixed ?? this.isFixed,
    );
  }

  @override
  List<Object?> get props => [
        id,
        concept,
        amount,
        numberFortnight,
        isFixed,
      ];
}

part of 'form_debt_cubit.dart';

class FormDebtState extends Equatable {
  final String id;
  final String concept;
  final String amount;
  final String isMine;

  const FormDebtState({
    this.id = "",
    this.concept = "",
    this.amount = "",
    this.isMine = "",
  });

  FormDebtState copyWith({
    String? id,
    String? concept,
    String? amount,
    String? isMine,
  }) {
    return FormDebtState(
      id: id ?? this.id,
      concept: concept ?? this.concept,
      amount: amount ?? this.amount,
      isMine: isMine ?? this.isMine,
    );
  }

  @override
  List<Object?> get props => [
        id,
        concept,
        amount,
        isMine,
      ];
}

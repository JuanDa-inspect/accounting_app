import 'package:accounting_app/modules/debts/domain/entities/debt.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'form_debt_state.dart';

class FormDebtCubit extends Cubit<FormDebtState> {
  FormDebtCubit() : super(const FormDebtState());

  void setForm({
    String? id,
    String? concept,
    String? amount,
    String? isMine,
  }) {
    emit(state.copyWith(
      id: id,
      concept: concept,
      amount: amount,
      isMine: isMine,
    ));
  }

  void setFormByBack(Debt debt) {
    setForm(
      id: debt.id.toString(),
      concept: debt.concept,
      amount: debt.amount.toString(),
      isMine: debt.isMine.toString(),
    );
  }

  void reset() {
    emit(const FormDebtState());
  }
}

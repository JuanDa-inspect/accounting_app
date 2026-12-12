import 'package:accounting_app/modules/future_expenses/domain/entities/future_expense.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'form_future_expense_state.dart';

class FormFutureExpenseCubit extends Cubit<FormFutureExpenseState> {
  FormFutureExpenseCubit() : super(const FormFutureExpenseState());

  void setForm({
    String? id,
    String? concept,
    String? amount,
    String? numberFortnight,
    String? isFixed,
  }) {
    emit(state.copyWith(
      id: id ?? state.id,
      concept: concept ?? state.concept,
      amount: amount ?? state.amount,
      numberFortnight: numberFortnight ?? state.numberFortnight,
      isFixed: isFixed ?? state.isFixed,
    ));
  }

  void setFormByBack(FutureExpense futureExpense) {
    setForm(
      id: futureExpense.id.toString(),
      concept: futureExpense.concept,
      amount: futureExpense.amount.toString(),
    );
  }

  void reset() {
    emit(const FormFutureExpenseState());
  }
}

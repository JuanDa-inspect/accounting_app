import 'package:accounting_app/modules/expenses/domain/entities/expense.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'form_expense_state.dart';

class FormExpenseCubit extends Cubit<FormExpenseState> {
  FormExpenseCubit() : super(const FormExpenseState());

  void setForm({
    String? id,
    String? concept,
    String? amount,
    String? numberFortnight,
    String? isFixed,
  }) {
    emit(
      state.copyWith(
        id: id,
        concept: concept,
        amount: amount,
        numberFortnight: numberFortnight,
        isFixed: isFixed,
      ),
    );
  }

  void setFormByBack(Expense expense) {
    setForm(
      id: expense.id.toString(),
      concept: expense.concept,
      amount: expense.amount.toString(),
      numberFortnight: expense.numberFortnight.toString(),
      isFixed: expense.isFixed.toString(),
    );
  }

  bool validationForm() {
    return (state.concept.length > 1 &&
        int.tryParse(state.amount) != null &&
        [1, 2].contains(int.tryParse(state.numberFortnight)) &&
        ["true", "false"].contains(state.isFixed));
  }

  void reset() {
    setForm(
      id: "",
      concept: "",
      amount: "",
      numberFortnight: "1",
      isFixed: "true",
    );
  }
}

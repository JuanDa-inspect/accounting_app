import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/expenses/domain/entities/expense.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class CreateExpensesController extends ControllerEntity {
  CreateExpensesController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final ExpensesCubit _expensesCubit = getIt<ExpensesCubit>();
  final FormExpenseCubit _formExpensesCubit = getIt<FormExpenseCubit>();

  void clearData() {
    _formExpensesCubit.reset();
  }

  Future<ResponseControllerEntity?> createExpense() async {
    final formIsValid = _formExpensesCubit.validationForm();

    if (!formIsValid) {
      return ResponseControllerEntity(
        message: "Formulario invalido",
        status: false,
      );
    }

    overlayShow();

    final response = await _expensesCubit.createExpense(
      Expense(
        id: 1,
        concept: _formExpensesCubit.state.concept,
        amount: int.parse(_formExpensesCubit.state.amount),
        numberFortnight: int.parse(_formExpensesCubit.state.numberFortnight),
        isFixed: _formExpensesCubit.state.isFixed == "true",
      ),
    );

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        status: false,
        message: response.message,
      );
    }

    _formExpensesCubit.reset();

    return null;
  }
}

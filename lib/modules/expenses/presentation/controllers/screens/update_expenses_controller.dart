import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/expenses/domain/entities/expense.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class UpdateExpensesController extends ControllerEntity {
  UpdateExpensesController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final ExpensesCubit _expensesCubit = getIt<ExpensesCubit>();
  final FormExpenseCubit _formExpensesCubit = getIt<FormExpenseCubit>();

  Future<ResponseControllerEntity?> loadExpense(String id) async {
    overlayShow();

    final response = await _expensesCubit.getExpense(id);

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        status: false,
        message: response.message,
      );
    }

    _formExpensesCubit.setFormByBack(response.data!);

    return null;
  }

  Future<ResponseControllerEntity?> updateExpense() async {
    overlayShow();

    final formIsValid = _formExpensesCubit.validationForm();

    if (!formIsValid) {
      return ResponseControllerEntity(
        message: "Formulario invalido",
        status: false,
      );
    }

    final response = await _expensesCubit.updateExpense(
      Expense(
        id: int.parse(_formExpensesCubit.state.id),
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

    return null;
  }
}

import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/expenses/expenses_cubit.dart';
import 'package:accounting_app/modules/future_expenses/expenses_future.dart';
import 'package:accounting_app/modules/shared/domain/entities/entities.dart';

class TransferFutureExpenseController extends ControllerEntity {
  TransferFutureExpenseController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final FutureExpensesCubit _futureExpense = getIt<FutureExpensesCubit>();
  final FormFutureExpenseCubit _formFutureExpense =
      getIt<FormFutureExpenseCubit>();
  final ExpensesCubit _expensesCubit = getIt<ExpensesCubit>();

  Future<ResponseControllerEntity?> loadExpense(String id) async {
    overlayShow();

    final response = await _futureExpense.getExpense(id);

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        status: false,
        message: response.message,
      );
    }

    _formFutureExpense.setFormByBack(response.data!);

    return null;
  }

  Future<ResponseControllerEntity?> transferFutureExpense() async {
    Response response;

    overlayShow();

    response = await _futureExpense.transferToExpense(
      id: _formFutureExpense.state.id,
      numberFortnight: _formFutureExpense.state.numberFortnight,
      isFixed: _formFutureExpense.state.isFixed == "true",
    );

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        status: false,
        message: response.message,
      );
    }

    overlayShow();

    response = await _expensesCubit.getAllData();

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

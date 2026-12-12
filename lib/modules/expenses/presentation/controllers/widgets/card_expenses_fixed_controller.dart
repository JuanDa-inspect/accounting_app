import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/expenses/expenses_cubit.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/future_expenses/future_expenses_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/entities.dart';

class CardExpensesFixedController extends ControllerEntity {
  CardExpensesFixedController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final ExpensesCubit _expensesCubit = getIt<ExpensesCubit>();
  final FutureExpensesCubit _futureExpensesCubit = getIt<FutureExpensesCubit>();

  Future<ResponseControllerEntity?> deleteExpense(String id) async {
    overlayShow();

    final response = await _expensesCubit.deleteExpense(id);

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        message: response.message,
        status: response.status,
      );
    }

    return null;
  }

  Future<ResponseControllerEntity?> transferExpense(String id) async {
    Response response;

    overlayShow();

    response = await _expensesCubit.transferToFutureExpense(id);

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        message: response.message,
        status: response.status,
      );
    }
    overlayShow();

    response = await _futureExpensesCubit.getAllData();

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        message: response.message,
        status: response.status,
      );
    }

    return null;
  }
}

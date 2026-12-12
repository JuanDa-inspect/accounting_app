import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/future_expenses/domain/entities/future_expense.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class UpdateFutureExpenseController extends ControllerEntity {
  UpdateFutureExpenseController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final FutureExpensesCubit _futureExpensesCubit = getIt<FutureExpensesCubit>();
  final FormFutureExpenseCubit _formFutureExpenseCubit =
      getIt<FormFutureExpenseCubit>();

  Future<ResponseControllerEntity?> loadExpense(String id) async {
    overlayShow();

    final response = await _futureExpensesCubit.getExpense(id);

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        status: false,
        message: response.message,
      );
    }

    _formFutureExpenseCubit.setFormByBack(response.data!);

    return null;
  }

  Future<ResponseControllerEntity?> updateExpense() async {
    overlayShow();

    final response = await _futureExpensesCubit.updateFutureExpense(
      FutureExpense(
        id: int.parse(_formFutureExpenseCubit.state.id),
        concept: _formFutureExpenseCubit.state.concept,
        amount: int.parse(_formFutureExpenseCubit.state.amount),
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

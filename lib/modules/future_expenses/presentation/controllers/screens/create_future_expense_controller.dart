import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/future_expenses/domain/entities/future_expense.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class CreateFutureExpenseController extends ControllerEntity {
  CreateFutureExpenseController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final FutureExpensesCubit _futureExpensesCubit = getIt<FutureExpensesCubit>();
  final FormFutureExpenseCubit _formFutureExpenseCubit =
      getIt<FormFutureExpenseCubit>();

  void clearData() {
    _formFutureExpenseCubit.reset();
  }

  Future<ResponseControllerEntity?> createFutureExpense() async {
    overlayShow();

    final response = await _futureExpensesCubit.createFutureExpense(
      FutureExpense(
        id: 1,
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

    _formFutureExpenseCubit.reset();

    return null;
  }
}

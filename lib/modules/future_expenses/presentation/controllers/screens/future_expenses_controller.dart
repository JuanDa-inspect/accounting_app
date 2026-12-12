import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/future_expenses/future_expenses_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class FutureExpensesController extends ControllerEntity {
  FutureExpensesController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final FutureExpensesCubit _futureExpensesCubit = getIt<FutureExpensesCubit>();

  Future<ResponseControllerEntity?> getAllData() async {
    overlayShow();

    final response = await _futureExpensesCubit.getAllData();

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

  Future<ResponseControllerEntity?> deleteFutureExpense(String id) async {
    overlayShow();

    final response = await _futureExpensesCubit.deleteExpense(id);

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

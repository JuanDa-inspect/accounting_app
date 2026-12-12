import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/debts/debts_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/entities.dart';

class DebtsController extends ControllerEntity {
  DebtsController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final DebtsCubit _debtsCubit = getIt<DebtsCubit>();

  Future<ResponseControllerEntity?> getData() async {
    overlayShow();

    final response = await _debtsCubit.getAllData();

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

  Future<ResponseControllerEntity?> deleteDebt(String id) async {
    overlayShow();

    final response = await _debtsCubit.deleteDebt(id);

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

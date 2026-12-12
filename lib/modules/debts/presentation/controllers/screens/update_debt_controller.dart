import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/debts/domain/entities/debt.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/debts/debts_cubit.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/form_debt/form_debt_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class UpdateDebtController extends ControllerEntity {
  UpdateDebtController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final DebtsCubit _debtsCubit = getIt<DebtsCubit>();
  final FormDebtCubit _formDebtCubit = getIt<FormDebtCubit>();

  Future<ResponseControllerEntity?> loadDebt(String id) async {
    overlayShow();

    final response = await _debtsCubit.getDebt(id);

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        message: response.message,
        status: response.status,
      );
    }

    _formDebtCubit.setFormByBack(response.data!);

    return null;
  }

  Future<ResponseControllerEntity?> updateDebt() async {
    overlayShow();

    final response = await _debtsCubit.updateDebt(
      Debt(
        id: int.parse(_formDebtCubit.state.id),
        concept: _formDebtCubit.state.concept,
        amount: int.parse(_formDebtCubit.state.amount),
        isMine: _formDebtCubit.state.isMine == "true",
      ),
    );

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

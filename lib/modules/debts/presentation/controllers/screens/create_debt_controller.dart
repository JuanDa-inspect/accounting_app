import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/debts/domain/entities/debt.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/debts/debts_cubit.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/form_debt/form_debt_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class CreateDebtController extends ControllerEntity {
  CreateDebtController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final DebtsCubit _debtsCubit = getIt<DebtsCubit>();
  final FormDebtCubit _formDebtCubit = getIt<FormDebtCubit>();

  void clearData() {
    _formDebtCubit.reset();
  }

  Future<ResponseControllerEntity?> createDebt() async {
    overlayShow();

    final response = await _debtsCubit.createDebt(
      Debt(
        id: 1,
        concept: _formDebtCubit.state.concept,
        amount: int.parse(_formDebtCubit.state.amount),
        isMine: _formDebtCubit.state.isMine == "true",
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

    _formDebtCubit.reset();

    return null;
  }
}

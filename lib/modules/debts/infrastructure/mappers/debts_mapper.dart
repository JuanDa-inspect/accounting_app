import 'package:accounting_app/modules/debts/domain/entities/entities.dart';
import 'package:accounting_app/modules/shared/config/models/debt_model.dart';

class DebtsMapper {
  static List<Debt> debtsToEntity(List<DebtModel> debts) => List<Debt>.from(
        debts.map(
          (debt) => Debt(
            id: debt.id,
            concept: debt.concept,
            amount: debt.amount,
            isMine: debt.isMine,
          ),
        ),
      );

  static Debt debtToEntity(DebtModel debt) => Debt(
        id: debt.id,
        concept: debt.concept,
        amount: debt.amount,
        isMine: debt.isMine,
      );
}

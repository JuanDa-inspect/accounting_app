import 'package:accounting_app/modules/debts/domain/entities/debt.dart';

class Debts {
  final List<Debt> debts;
  final int totalDebts;
  final int totalOustandingDebts;

  const Debts({
    required this.debts,
    required this.totalDebts,
    required this.totalOustandingDebts,
  });
}

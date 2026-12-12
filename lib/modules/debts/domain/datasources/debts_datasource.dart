import 'package:accounting_app/modules/shared/domain/entities/response.dart';

import '../entities/entities.dart';

abstract class DebtsDatasource {
  Future<Response> createDebt(Debt debt);

  Future<Response<Debts>> getAll();

  Future<Response<Debt>> getById(int id);

  Future<Response> updateDebt(Debt debt);

  Future<Response> deleteDebt(int id);
}

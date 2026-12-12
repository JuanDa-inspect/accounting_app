import 'package:accounting_app/modules/shared/domain/entities/response.dart';

import '../entities/entities.dart';

abstract class FutureExpensesDatasource {
  Future<Response> createFutureExpense(FutureExpense futureExpense);

  Future<Response<FutureExpenses>> getAll();

  Future<Response<FutureExpense>> getById(int id);

  Future<Response> update(FutureExpense futureExpense);

  Future<Response> delete(int id);

  Future<Response> transferToExpense({
    required int id,
    required int numberFortnight,
    required bool isFixed,
  });
}

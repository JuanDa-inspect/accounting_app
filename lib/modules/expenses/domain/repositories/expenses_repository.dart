import 'package:accounting_app/modules/shared/domain/entities/response.dart';

import '../entities/entities.dart';

abstract class ExpensesRepository {
  Future<Response> createExpense(Expense expense);

  Future<Response<Expenses>> getAll();

  Future<Response<Expense>> getById(int id);

  Future<Response> updateExpense(Expense expense);

  Future<Response> deleteExpense(int id);

  Future<Response> transferToFutureExpense(int id);
}

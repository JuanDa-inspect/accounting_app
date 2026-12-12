import 'package:accounting_app/modules/future_expenses/domain/datasources/future_expenses_datasource.dart';
import 'package:accounting_app/modules/future_expenses/domain/repositories/repositories.dart';
import 'package:accounting_app/modules/future_expenses/infrastructure/datasources/future_expenses_datasource_impl.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';

import 'package:accounting_app/modules/future_expenses/domain/entities/entities.dart';
import 'package:isar/isar.dart';

class FutureExpensesRepositoryImpl implements FutureExpenseRepository {
  final Future<Isar> db;
  final FutureExpensesDatasource _datasource;

  FutureExpensesRepositoryImpl({
    required this.db,
    FutureExpensesDatasource? datasource,
  }) : _datasource = datasource ?? FutureExpensesDatasourceImpl(db: db);

  @override
  Future<Response> createFutureExpense(FutureExpense futureExpense) {
    return _datasource.createFutureExpense(futureExpense);
  }

  @override
  Future<Response<FutureExpenses>> getAll() {
    return _datasource.getAll();
  }

  @override
  Future<Response<FutureExpense>> getById(int id) {
    return _datasource.getById(id);
  }

  @override
  Future<Response> update(FutureExpense futureExpense) {
    return _datasource.update(futureExpense);
  }

  @override
  Future<Response> delete(int id) {
    return _datasource.delete(id);
  }

  @override
  Future<Response> transferToExpense({
    required int id,
    required int numberFortnight,
    required bool isFixed,
  }) {
    return _datasource.transferToExpense(
      id: id,
      numberFortnight: numberFortnight,
      isFixed: isFixed,
    );
  }
}

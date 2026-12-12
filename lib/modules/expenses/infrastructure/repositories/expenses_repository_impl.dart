import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:isar/isar.dart';

import '../../domain/domain.dart';
import '../datasources/expenses_datasource_impl.dart';

class ExpensesRepositoryImpl implements ExpensesRepository {
  final Future<Isar> db;
  final ExpensesDatasource _datasource;

  ExpensesRepositoryImpl({
    required this.db,
    ExpensesDatasource? datasource,
  }) : _datasource = datasource ?? ExpensesDatasourceImpl(db: db);

  @override
  Future<Response> createExpense(Expense expense) async {
    return await _datasource.createExpense(expense);
  }

  @override
  Future<Response<Expenses>> getAll() async {
    return await _datasource.getAll();
  }

  @override
  Future<Response<Expense>> getById(int id) async {
    return await _datasource.getById(id);
  }

  @override
  Future<Response> updateExpense(Expense expense) async {
    return await _datasource.updateExpense(expense);
  }

  @override
  Future<Response> deleteExpense(int id) async {
    return await _datasource.deleteExpense(id);
  }

  @override
  Future<Response> transferToFutureExpense(int id) async {
    return await _datasource.transferToFutureExpense(id);
  }
}

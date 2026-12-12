import 'package:accounting_app/modules/future_expenses/domain/datasources/future_expenses_datasource.dart';
import 'package:accounting_app/modules/future_expenses/domain/entities/future_expense.dart';
import 'package:accounting_app/modules/future_expenses/domain/entities/future_expenses.dart';
import 'package:accounting_app/modules/future_expenses/infrastructure/mappers/future_expense_mapper.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:accounting_app/modules/shared/config/models/expense_model.dart';
import 'package:isar/isar.dart';

class FutureExpensesDatasourceImpl implements FutureExpensesDatasource {
  final Future<Isar> db;

  FutureExpensesDatasourceImpl({required this.db});

  @override
  Future<Response> createFutureExpense(FutureExpense futureExpense) async {
    try {
      final isar = await db;

      final ExpenseModel newExpense = ExpenseModel()
        ..concept = futureExpense.concept
        ..amount = futureExpense.amount
        ..numberFortnight = 0
        ..isFixed = null;

      await isar.writeTxn(() async {
        await isar.expenseModels.put(newExpense);
      });

      return const Response(message: "", status: true);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<FutureExpenses>> getAll() async {
    try {
      final isar = await db;

      final futureExpenses =
          await isar.expenseModels.filter().numberFortnightEqualTo(0).findAll();

      final totalDebt = await isar.expenseModels
          .filter()
          .numberFortnightEqualTo(0)
          .amountProperty()
          .sum();

      final data = FutureExpenseMapper.futureExpensesToEntity(futureExpenses);

      return Response(
          message: "",
          status: true,
          data: FutureExpenses(expenses: data, totalDebt: totalDebt));
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<FutureExpense>> getById(int id) async {
    try {
      final isar = await db;

      final expense = await isar.expenseModels.get(id);

      if (expense == null) {
        return const Response(message: "No encontrado", status: false);
      }

      final data = FutureExpenseMapper.futureExpenseToEntity(expense);

      return Response(
        message: "",
        status: true,
        data: data,
      );
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response> update(FutureExpense futureExpense) async {
    try {
      final isar = await db;

      final ExpenseModel newExpense = ExpenseModel()
        ..id = futureExpense.id
        ..concept = futureExpense.concept
        ..amount = futureExpense.amount
        ..numberFortnight = 0;

      await isar.writeTxn(() async {
        await isar.expenseModels.put(newExpense);
      });

      return const Response(
        message: "",
        status: true,
      );
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response> delete(int id) async {
    try {
      final isar = await db;
      bool isSuccess = false;

      await isar.writeTxn(() async {
        isSuccess = await isar.expenseModels.delete(id);
      });

      return Response(message: "", status: isSuccess);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response> transferToExpense({
    required int id,
    required int numberFortnight,
    required bool isFixed,
  }) async {
    try {
      final isar = await db;

      await isar.writeTxn(() async {
        final existing = await isar.expenseModels.get(id);

        if (existing == null) throw Exception('Registro no encontrado');

        existing.numberFortnight = numberFortnight;
        existing.isFixed = isFixed;

        await isar.expenseModels.put(existing);
      });

      return const Response(message: "", status: true);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }
}

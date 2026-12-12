import 'package:accounting_app/modules/expenses/domain/datasources/expenses_datasource.dart';
import 'package:accounting_app/modules/expenses/domain/entities/entities.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:accounting_app/modules/shared/config/models/models.dart';
import 'package:isar/isar.dart';

import '../mappers/mappers.dart';

class ExpensesDatasourceImpl implements ExpensesDatasource {
  final Future<Isar> db;

  ExpensesDatasourceImpl({required this.db});

  @override
  Future<Response> createExpense(Expense expense) async {
    try {
      final isar = await db;

      final ExpenseModel newExpense = ExpenseModel()
        ..concept = expense.concept
        ..amount = expense.amount
        ..numberFortnight = expense.numberFortnight
        ..isFixed = expense.isFixed;

      await isar.writeTxn(() async {
        await isar.expenseModels.put(newExpense);
      });

      return const Response(message: "", status: true);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<Expenses>> getAll() async {
    try {
      final isar = await db;

      final expenses = await isar.expenseModels.where().findAll();
      final totalFirstAmount = await isar.expenseModels
          .filter()
          .numberFortnightEqualTo(1)
          .amountProperty()
          .sum();
      final totalLastAmount = await isar.expenseModels
          .filter()
          .numberFortnightEqualTo(2)
          .amountProperty()
          .sum();

      final data = ExpenseMapper.expensesToEntity(expenses);

      return Response(
        message: "",
        status: true,
        data: Expenses(
          data: data,
          firstDebt: totalFirstAmount,
          lastDebt: totalLastAmount,
        ),
      );
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<Expense>> getById(int id) async {
    try {
      final isar = await db;

      final expense = await isar.expenseModels.get(id);

      if (expense == null) {
        return const Response(message: "No encontrado", status: false);
      }

      final data = ExpenseMapper.expenseToEntity(expense);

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
  Future<Response> updateExpense(Expense expense) async {
    try {
      final isar = await db;

      final ExpenseModel newExpense = ExpenseModel()
        ..id = expense.id
        ..concept = expense.concept
        ..amount = expense.amount
        ..numberFortnight = expense.numberFortnight
        ..isFixed = expense.isFixed;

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
  Future<Response> deleteExpense(int id) async {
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
  Future<Response> transferToFutureExpense(int id) async {
    try {
      final isar = await db;

      await isar.writeTxn(() async {
        final existing = await isar.expenseModels.get(id);

        if (existing == null) throw Exception('Registro no encontrado');

        existing.numberFortnight = 0;
        existing.isFixed = null;

        await isar.expenseModels.put(existing);
      });

      return const Response(message: "", status: true);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }
}

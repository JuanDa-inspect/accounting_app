import 'package:accounting_app/modules/debts/domain/entities/entities.dart';
import 'package:accounting_app/modules/debts/infrastructure/mappers/debts_mapper.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:accounting_app/modules/shared/config/models/debt_model.dart';
import 'package:isar/isar.dart';

import '../../domain/datasources/debts_datasource.dart';

class DebtsDatasourceImpl implements DebtsDatasource {
  final Future<Isar> db;

  DebtsDatasourceImpl({required this.db});

  @override
  Future<Response> createDebt(Debt debt) async {
    try {
      final isar = await db;

      final DebtModel newDebt = DebtModel()
        ..concept = debt.concept
        ..amount = debt.amount
        ..isMine = debt.isMine;

      await isar.writeTxn(() async {
        await isar.debtModels.put(newDebt);
      });

      return const Response(message: "", status: true);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<Debts>> getAll() async {
    try {
      final isar = await db;

      final debts = await isar.debtModels.where().findAll();
      final totalDebts = await isar.debtModels
          .filter()
          .isMineEqualTo(true)
          .amountProperty()
          .sum();
      final totalOustandingDebts = await isar.debtModels
          .filter()
          .isMineEqualTo(false)
          .amountProperty()
          .sum();

      final data = DebtsMapper.debtsToEntity(debts);

      return Response(
        message: "",
        status: true,
        data: Debts(
          debts: data,
          totalDebts: totalDebts,
          totalOustandingDebts: totalOustandingDebts,
        ),
      );
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<Debt>> getById(int id) async {
    try {
      final isar = await db;

      final debt = await isar.debtModels.get(id);

      if (debt == null) {
        return const Response(message: "No encontrado", status: false);
      }

      final data = DebtsMapper.debtToEntity(debt);

      return Response(message: "", status: true, data: data);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response> updateDebt(Debt debt) async {
    try {
      final isar = await db;

      final DebtModel newDebt = DebtModel()
        ..id = debt.id
        ..concept = debt.concept
        ..amount = debt.amount
        ..isMine = debt.isMine;

      await isar.writeTxn(() async {
        await isar.debtModels.put(newDebt);
      });

      return const Response(message: "", status: true);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response> deleteDebt(int id) async {
    try {
      final isar = await db;

      await isar.writeTxn(() async {
        await isar.debtModels.delete(id);
      });

      return const Response(message: "", status: true);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }
}

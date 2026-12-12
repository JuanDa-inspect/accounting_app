import 'package:accounting_app/modules/debts/domain/datasources/datasources.dart';
import 'package:accounting_app/modules/debts/domain/entities/debt.dart';
import 'package:accounting_app/modules/debts/domain/entities/debts.dart';
import 'package:accounting_app/modules/debts/domain/repositories/debts_repository.dart';
import 'package:accounting_app/modules/debts/infrastructure/datasources/debts_datasource_impl.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:isar/isar.dart';

class DebtsRepositoryImpl implements DebtsRepository {
  final Future<Isar> db;
  final DebtsDatasource _datasource;

  DebtsRepositoryImpl({
    required this.db,
    DebtsDatasource? datasource,
  }) : _datasource = datasource ?? DebtsDatasourceImpl(db: db);

  @override
  Future<Response> createDebt(Debt debt) {
    return _datasource.createDebt(debt);
  }

  @override
  Future<Response<Debts>> getAll() {
    return _datasource.getAll();
  }

  @override
  Future<Response<Debt>> getById(int id) {
    return _datasource.getById(id);
  }

  @override
  Future<Response> updateDebt(Debt debt) {
    return _datasource.updateDebt(debt);
  }

  @override
  Future<Response> deleteDebt(int id) {
    return _datasource.deleteDebt(id);
  }
}

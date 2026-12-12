import 'package:accounting_app/modules/auth/domain/domain.dart';
import 'package:accounting_app/modules/auth/infrastructure/datasources/auth_datasource_impl.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:isar/isar.dart';

class AuthRepositoryImpl implements AuthRepository {
  final Future<Isar> db;
  final AuthDatasource _datasource;

  AuthRepositoryImpl({
    required this.db,
    AuthDatasource? datasource,
  }) : _datasource = datasource ?? AuthDatasourceImpl(db: db);

  @override
  Future<Response<User>> createUser(User user) {
    return _datasource.createUser(user);
  }

  @override
  Future<Response<User>> getUser(int id) {
    return _datasource.getUser(id);
  }

  @override
  Future<Response<User>> updateUser(User user) {
    return _datasource.updateUser(user);
  }
}

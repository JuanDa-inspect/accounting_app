import 'package:accounting_app/modules/auth/domain/datasources/datasources.dart';
import 'package:accounting_app/modules/auth/domain/entities/user.dart';
import 'package:accounting_app/modules/auth/infrastructure/mappers/user_mapper.dart';
import 'package:accounting_app/modules/shared/config/models/user_model.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:isar/isar.dart';

class AuthDatasourceImpl implements AuthDatasource {
  final Future<Isar> db;

  AuthDatasourceImpl({required this.db});

  @override
  Future<Response<User>> createUser(User user) async {
    try {
      final isar = await db;

      final UserModel newUser = UserModel()
        ..username = user.username
        ..email = user.email
        ..img = user.img
        ..numberFortnight = user.numberFortnight
        ..profitFirstFortnight = user.profitFirstFortnight
        ..profitLastFortnight = user.profitLastFortnight;

      await isar.writeTxn(() async {
        await isar.userModels.put(newUser);
      });

      final data = UserMapper.userToEntity(newUser);

      return Response(message: "", status: true, data: data);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<User>> getUser(int id) async {
    try {
      final isar = await db;

      final user = await isar.userModels.get(id);

      if (user == null) {
        return const Response(message: "No encontrado", status: false);
      }

      final data = UserMapper.userToEntity(user);

      return Response(message: "", status: true, data: data);
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }

  @override
  Future<Response<User>> updateUser(User user) async {
    try {
      final isar = await db;

      final UserModel userModel = UserModel()
        ..id = user.id
        ..username = user.username
        ..email = user.email
        ..img = user.img
        ..numberFortnight = user.numberFortnight
        ..profitFirstFortnight = user.profitFirstFortnight
        ..profitLastFortnight = user.profitLastFortnight;

      await isar.writeTxn(() async {
        await isar.userModels.put(userModel);
      });

      final data = UserMapper.userToEntity(userModel);

      return Response(
        message: "Usuario actualizado correctamente",
        status: true,
        data: data,
      );
    } catch (e) {
      return Response(message: e.toString(), status: false);
    }
  }
}

import 'package:accounting_app/modules/shared/domain/entities/response.dart';

import '../entities/user.dart';

abstract class AuthRepository {
  Future<Response<User>> createUser(User user);

  Future<Response<User>> getUser(int id);

  Future<Response<User>> updateUser(User user);
}

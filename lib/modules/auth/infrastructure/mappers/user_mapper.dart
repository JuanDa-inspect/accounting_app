import 'package:accounting_app/modules/auth/domain/entities/user.dart';
import 'package:accounting_app/modules/shared/config/models/user_model.dart';

class UserMapper {
  static User userToEntity(UserModel user) => User(
        id: user.id,
        username: user.username,
        email: user.email,
        img: user.img,
        numberFortnight: user.numberFortnight,
        profitFirstFortnight: user.profitFirstFortnight,
        profitLastFortnight: user.profitLastFortnight,
      );
}

import 'package:isar/isar.dart';

part 'user_model.g.dart';

@Collection()
class UserModel {
  Id id = Isar.autoIncrement;
  late String username;
  late String email;
  late String img;
  late int numberFortnight;
  late int profitFirstFortnight;
  late int profitLastFortnight;

  UserModel();
}

import 'package:isar/isar.dart';

part 'debt_model.g.dart';

@Collection()
class DebtModel {
  Id id = Isar.autoIncrement;
  late String concept;
  late int amount;
  late bool isMine;

  DebtModel();
}

import 'package:isar/isar.dart';

part 'expense_model.g.dart';

@Collection()
class ExpenseModel {
  Id id = Isar.autoIncrement;
  late String concept;
  late int amount;
  late int numberFortnight;
  bool? isFixed;

  ExpenseModel();
}

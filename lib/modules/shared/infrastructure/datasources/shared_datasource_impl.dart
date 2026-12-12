import 'package:accounting_app/modules/shared/config/models/models.dart';
import 'package:accounting_app/modules/shared/domain/datasources/shared_datasource.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class SharedDatasourceImpl implements SharedDatasource {
  late Future<Isar> db;

  SharedDatasourceImpl() {
    db = _initializeDB();
  }

  Future<Isar> _initializeDB() async {
    final dir = await getApplicationDocumentsDirectory();

    if (Isar.instanceNames.isEmpty) {
      return await Isar.open(
        [ExpenseModelSchema, DebtModelSchema, UserModelSchema],
        directory: dir.path,
        inspector: true,
      );
    }

    return Future.value(Isar.getInstance());
  }

  Future<Isar> get database => db;
}

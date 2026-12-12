import 'package:accounting_app/modules/shared/domain/datasources/shared_datasource.dart';
import 'package:accounting_app/modules/shared/domain/repositories/shared_repository.dart';
import 'package:accounting_app/modules/shared/infrastructure/datasources/shared_datasource_impl.dart';

class SharedRepositoryImpl implements SharedRepository {
  final SharedDatasource _datasource;

  SharedRepositoryImpl({
    SharedDatasource? datasource,
  }) : _datasource = datasource ?? SharedDatasourceImpl();
}

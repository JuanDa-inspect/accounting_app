import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:accounting_app/modules/auth/infrastructure/repositories/auth_repository_impl.dart';
import 'package:accounting_app/modules/future_expenses/infrastructure/repositories/future_expenses_repository_impl.dart';
import 'package:accounting_app/modules/expenses/infrastructure/repositories/expenses_repository_impl.dart';
import 'package:accounting_app/modules/debts/infrastructure/repositories/debts_repository_impl.dart';
import 'package:accounting_app/modules/shared/infrastructure/datasources/shared_datasource_impl.dart';

import 'package:accounting_app/modules/auth/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/cubits.dart';

import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:isar/isar.dart';

GetIt getIt = GetIt.instance;

void serviceLocatorInit() {
  getIt.registerSingleton(const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  ));

  getIt.registerSingleton<Future<Isar>>(SharedDatasourceImpl().db);

  getIt.registerLazySingleton(
    () => AuthCubit(AuthRepositoryImpl(db: getIt<Future<Isar>>())),
  );

  getIt.registerLazySingleton(
    () => ExpensesCubit(
      ExpensesRepositoryImpl(db: getIt<Future<Isar>>()),
    ),
  );

  getIt.registerLazySingleton(() => FormExpenseCubit());

  getIt.registerLazySingleton(
    () => FutureExpensesCubit(
      FutureExpensesRepositoryImpl(db: getIt<Future<Isar>>()),
    ),
  );

  getIt.registerLazySingleton(() => FormFutureExpenseCubit());

  getIt.registerLazySingleton(
    () => DebtsCubit(
      DebtsRepositoryImpl(db: getIt<Future<Isar>>()),
    ),
  );

  getIt.registerLazySingleton(() => FormDebtCubit());

  getIt.registerLazySingleton(() => ThemeCubit());
}

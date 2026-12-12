import 'package:accounting_app/modules/future_expenses/domain/entities/entities.dart';
import 'package:accounting_app/modules/future_expenses/domain/repositories/future_expenses_repository.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'future_expenses_state.dart';

class FutureExpensesCubit extends Cubit<FutureExpensesState> {
  final FutureExpenseRepository _repository;

  FutureExpensesCubit(this._repository) : super(const FutureExpensesState());

  void setState({
    List<FutureExpense>? futureExpenses,
    bool? isLoading,
  }) {
    emit(state.copyWith(
      futureExpenses: futureExpenses,
      isLoading: isLoading,
    ));
  }

  Future<Response> createFutureExpense(FutureExpense futureExpense) async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    final futureExpenseNew = FutureExpense(
      id: 1,
      concept: futureExpense.concept,
      amount: futureExpense.amount,
    );

    response = await _repository.createFutureExpense(futureExpenseNew);

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  Future<Response> getAllData() async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    final response = await _repository.getAll();

    if (response.status) {
      emit(
        state.copyWith(
          futureExpenses: response.data?.expenses,
          totalDebt: response.data?.totalDebt,
        ),
      );
    }

    emit(state.copyWith(isLoading: false));

    return response;
  }

  Future<Response<FutureExpense>> getExpense(String id) async {
    if (state.isLoading) return const Response(message: "", status: true);

    final index = int.tryParse(id);

    if (index == null) {
      return const Response(
          message: "El ID proporcionado no es válido", status: false);
    }

    emit(state.copyWith(isLoading: true));

    final response = await _repository.getById(index);

    if (response.status) {
      emit(state.copyWith(futureExpenseSelected: response.data));
    }

    emit(state.copyWith(isLoading: false));

    return response;
  }

  Future<Response> updateFutureExpense(FutureExpense futureExpense) async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.update(futureExpense);

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  Future<Response> deleteExpense(String id) async {
    if (state.isLoading) return const Response(message: "", status: true);

    final index = int.tryParse(id);

    if (index == null) {
      return const Response(
          message: "El ID proporcionado no es válido", status: false);
    }

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.delete(index);

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  Future<Response> transferToExpense({
    required String id,
    required String numberFortnight,
    required bool isFixed,
  }) async {
    if (state.isLoading) return const Response(message: "", status: true);

    final index = int.tryParse(id);

    if (index == null) {
      return const Response(
        message: "El ID proporcionado no es válido",
        status: false,
      );
    }

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.transferToExpense(
      id: index,
      numberFortnight: int.parse(numberFortnight),
      isFixed: isFixed,
    );

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  int get totalAmountExpenses =>
      state.futureExpenses.fold(0, (sum, expense) => sum + expense.amount);
}

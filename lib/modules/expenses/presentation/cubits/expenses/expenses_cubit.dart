import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:accounting_app/modules/expenses/domain/domain.dart';

part 'expenses_state.dart';

class ExpensesCubit extends Cubit<ExpensesState> {
  final ExpensesRepository _repository;

  ExpensesCubit(this._repository) : super(const ExpensesState());

  void setState({
    List<Expense>? expenses,
    bool? isLoading,
  }) {
    emit(state.copyWith(
      expenses: expenses,
      isLoading: isLoading,
    ));
  }

  Future<Response> createExpense(Expense expense) async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    final expenseNew = Expense(
      id: 1,
      concept: expense.concept,
      amount: expense.amount,
      numberFortnight: expense.numberFortnight,
      isFixed: expense.isFixed,
    );

    response = await _repository.createExpense(expenseNew);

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
          expenses: response.data?.data,
          debtFirstFortnight: response.data?.firstDebt,
          debtLastFortnight: response.data?.lastDebt,
        ),
      );
    }

    emit(state.copyWith(isLoading: false));

    return response;
  }

  Future<Response<Expense>> getExpense(String id) async {
    if (state.isLoading) return const Response(message: "", status: true);

    final index = int.tryParse(id);

    if (index == null) {
      return const Response(
          message: "El ID proporcionado no es válido", status: false);
    }

    emit(state.copyWith(isLoading: true));

    final response = await _repository.getById(index);

    if (response.status) {
      emit(state.copyWith(expenseSelected: response.data));
    }

    emit(state.copyWith(isLoading: false));

    return response;
  }

  Future<Response> updateExpense(Expense expense) async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.updateExpense(expense);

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
      return const Response(message: "No encontrado", status: false);
    }

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.deleteExpense(index);

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  Future<Response> transferToFutureExpense(String id) async {
    if (state.isLoading) return const Response(message: "", status: true);

    final index = int.tryParse(id);

    if (index == null) {
      return const Response(message: "No encontrado", status: false);
    }

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.transferToFutureExpense(index);

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  List<Expense> filterExpenses({
    required bool isFixed,
    required int numberFortnight,
  }) {
    final List<Expense> expenses;

    if (isFixed) {
      expenses = _filterExpensesFixed(numberFortnight);
    } else {
      expenses = _filterExpensesNotFixed(numberFortnight);
    }

    return expenses;
  }

  List<Expense> _filterExpensesFixed(int isFirstFortnight) {
    final expensesFixed =
        state.expenses.where((expense) => expense.isFixed).toList();
    return expensesFixed
        .where((expense) => expense.numberFortnight == isFirstFortnight)
        .toList();
  }

  List<Expense> _filterExpensesNotFixed(int isFirstFortnight) {
    final expensesFixed =
        state.expenses.where((expense) => !expense.isFixed).toList();
    return expensesFixed
        .where((expense) => expense.numberFortnight == isFirstFortnight)
        .toList();
  }

  int surplusFirstFortnight(int amount) => amount - state.debtFirstFortnight;

  int surplusLastFortnight(int amount) => amount - state.debtLastFortnight;
}

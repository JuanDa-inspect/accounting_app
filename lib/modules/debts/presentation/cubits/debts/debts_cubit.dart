import 'package:accounting_app/modules/debts/domain/entities/entities.dart';
import 'package:accounting_app/modules/debts/domain/repositories/debts_repository.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'debts_state.dart';

class DebtsCubit extends Cubit<DebtsState> {
  final DebtsRepository _repository;

  DebtsCubit(this._repository) : super(const DebtsState());

  Future<Response> createDebt(Debt debt) async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    final debtNew = Debt(
      id: debt.id,
      concept: debt.concept,
      amount: debt.amount,
      isMine: debt.isMine,
    );

    response = await _repository.createDebt(debtNew);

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
          debts: response.data?.debts,
          totalDebt: response.data?.totalDebts,
          totalOutstandingDebt: response.data?.totalOustandingDebts,
        ),
      );
    }

    emit(state.copyWith(isLoading: false));

    return response;
  }

  Future<Response<Debt>> getDebt(String id) async {
    if (state.isLoading) return const Response(message: "", status: true);

    final index = int.tryParse(id);

    if (index == null) {
      return const Response(
          message: "El ID proporcionado no es válido", status: false);
    }

    emit(state.copyWith(isLoading: true));

    final response = await _repository.getById(index);

    if (response.status) {
      emit(state.copyWith(debtSelected: response.data));
    }

    emit(state.copyWith(isLoading: false));

    return response;
  }

  Future<Response> updateDebt(Debt debt) async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.updateDebt(debt);

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  Future<Response> deleteDebt(String id) async {
    if (state.isLoading) return const Response(message: "", status: true);

    final index = int.tryParse(id);

    if (index == null) {
      return const Response(message: "No encontrado", status: false);
    }

    emit(state.copyWith(isLoading: true));

    var response = const Response(message: '', status: false);

    response = await _repository.deleteDebt(index);

    emit(state.copyWith(isLoading: false));

    if (!response.status) {
      return response;
    }

    response = await getAllData();

    return response;
  }

  List<Debt> get filterDebtIsMine =>
      state.debts.where((debt) => debt.isMine).toList();

  List<Debt> get filterOutstandingDebt =>
      state.debts.where((debt) => !debt.isMine).toList();
}

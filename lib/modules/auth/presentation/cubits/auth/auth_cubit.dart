import 'package:accounting_app/modules/auth/domain/entities/user.dart';
import 'package:accounting_app/modules/auth/domain/repositories/auth_repository.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit(this._repository) : super(const AuthState());

  void setState({
    int? id,
    String? username,
    String? email,
    String? img,
    int? numberFortnight,
    int? profitFirstFortnight,
    int? profitLastFortnight,
  }) {
    emit(state.copyWith(
      id: id,
      username: username,
      email: email,
      img: img,
      numberFortnight: numberFortnight,
      profitFirstFortnight: profitFirstFortnight,
      profitLastFortnight: profitLastFortnight,
    ));
  }

  Future<Response<int?>> createUser() async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    final user = User(
      id: state.id,
      username: state.username,
      email: state.email,
      img: state.img,
      numberFortnight: state.numberFortnight,
      profitFirstFortnight: state.profitFirstFortnight,
      profitLastFortnight: state.profitLastFortnight,
    );

    final response = await _repository.createUser(user);

    if (response.status) {
      setState(
        id: response.data!.id,
        username: response.data!.username,
        email: response.data!.email,
        img: response.data!.img,
        numberFortnight: response.data!.numberFortnight,
        profitFirstFortnight: response.data!.profitFirstFortnight,
        profitLastFortnight: response.data!.profitLastFortnight,
      );
    }

    emit(state.copyWith(isLoading: false));

    return Response(
      message: response.message,
      status: response.status,
      data: response.data?.id,
    );
  }

  Future<Response> getUser(int id) async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    final response = await _repository.getUser(id);

    if (response.status) {
      setState(
        id: response.data!.id,
        username: response.data!.username,
        email: response.data!.email,
        img: response.data!.img,
        numberFortnight: response.data!.numberFortnight,
        profitFirstFortnight: response.data!.profitFirstFortnight,
        profitLastFortnight: response.data!.profitLastFortnight,
      );
    }

    emit(state.copyWith(isLoading: false));

    return Response(message: response.message, status: response.status);
  }

  Future<Response> updateUser() async {
    if (state.isLoading) return const Response(message: "", status: true);

    emit(state.copyWith(isLoading: true));

    final user = User(
      id: state.id,
      username: state.username,
      email: state.email,
      img: state.img,
      numberFortnight: state.numberFortnight,
      profitFirstFortnight: state.profitFirstFortnight,
      profitLastFortnight: state.profitLastFortnight,
    );

    final response = await _repository.updateUser(user);

    if (response.status) {
      setState(
        id: response.data!.id,
        username: response.data!.username,
        email: response.data!.email,
        img: response.data!.img,
        numberFortnight: response.data!.numberFortnight,
        profitFirstFortnight: response.data!.profitFirstFortnight,
        profitLastFortnight: response.data!.profitLastFortnight,
      );
    }

    emit(state.copyWith(isLoading: false));

    return response;
  }

  void saveProfitFortnight(int numberFortnight, int amount) {
    if (numberFortnight == 1) {
      setState(profitFirstFortnight: amount);

      return;
    }

    setState(profitLastFortnight: amount);
  }

  Response validateFortnight() {
    if (state.profitFirstFortnight == 1 || state.profitLastFortnight == 1) {
      return const Response(
        message: "Primero debes registrar tus ganacias para poder continuar",
        status: false,
      );
    }

    return const Response(
      message: '',
      status: true,
    );
  }
}

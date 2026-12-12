part of 'auth_cubit.dart';

class AuthState extends Equatable {
  final int id;
  final String username;
  final String email;
  final String img;
  final int numberFortnight;
  final int profitFirstFortnight;
  final int profitLastFortnight;
  final bool isLoading;

  const AuthState({
    this.id = 0,
    this.username = "",
    this.email = "",
    this.img = "",
    this.numberFortnight = 1,
    this.profitFirstFortnight = 0,
    this.profitLastFortnight = 0,
    this.isLoading = false,
  });

  AuthState copyWith({
    int? id,
    String? username,
    String? password,
    String? email,
    String? img,
    int? numberFortnight,
    int? profitFirstFortnight,
    int? profitLastFortnight,
    bool? isLoading,
  }) {
    return AuthState(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      img: img ?? this.img,
      numberFortnight: numberFortnight ?? this.numberFortnight,
      profitFirstFortnight: profitFirstFortnight ?? this.profitFirstFortnight,
      profitLastFortnight: profitLastFortnight ?? this.profitLastFortnight,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object> get props => [
        id,
        username,
        email,
        img,
        numberFortnight,
        profitFirstFortnight,
        profitLastFortnight,
        isLoading,
      ];
}

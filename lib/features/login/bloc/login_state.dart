abstract class LoginState {
  const LoginState();
}

class LoginInitial extends LoginState {
  final String email;
  final String password;
  final bool isEmailValid;
  final bool isPasswordValid;

  const LoginInitial({
    this.email = '',
    this.password = '',
    this.isEmailValid = true,
    this.isPasswordValid = true,
  });

  LoginInitial copyWith({
    String? email,
    String? password,
    bool? isEmailValid,
    bool? isPasswordValid,
  }) {
    return LoginInitial(
      email: email ?? this.email,
      password: password ?? this.password,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
    );
  }
}

class LoginSubmittedState extends LoginState {}

class LoginSuccessState extends LoginState {}

class LoginFailureState extends LoginState {
  final bool isEmailValid;
  final bool isPasswordValid;
  final String? errorMessage;

  const LoginFailureState({
    required this.isEmailValid,
    required this.isPasswordValid,
    this.errorMessage,
  });
}

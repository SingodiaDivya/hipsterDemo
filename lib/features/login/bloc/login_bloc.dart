import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginInitial()) {
    on<EmailChangedEvent>(_onEmailChanged);
    on<PasswordChangedEvent>(_onPasswordChanged);
    on<LoginSubmittedEvent>(_onLoginSubmitted);
  }

  Future<bool> _mockLogin(String email , String password) async{
    await Future.delayed(Duration(seconds:2));
    if(email=="divya@yopmail.com" && password=="test@1234"){
      return true;

    }
    else{
      return false;
    }

  }
// When user input an email address
  void _onEmailChanged(EmailChangedEvent event, Emitter<LoginState> emit) {
    if (state is LoginInitial) {
      final currentState = state as LoginInitial;
      final isEmailValid = _validateEmail(event.email);
      emit(currentState.copyWith(
        email: event.email,
        isEmailValid: isEmailValid,
      ));
    }
  }

// When user enters password
  void _onPasswordChanged(
      PasswordChangedEvent event, Emitter<LoginState> emit) {
    if (state is LoginInitial) {
      final currentState = state as LoginInitial;
      final isValid = event.password.length >= 8;

      emit(currentState.copyWith(
        password: event.password,
        isPasswordValid: isValid,
      ));
    }
  }

// when user wants to login: validate email and password
  Future<void> _onLoginSubmitted(LoginSubmittedEvent event, Emitter<LoginState> emit) async {
    if(state is LoginInitial) {
      final currentState = state as LoginInitial;

      final isEmailValid = _validateEmail(currentState.email);
      final isPasswordValid = currentState.password.length >= 8;


      if (!isEmailValid || !isPasswordValid) {
        emit(LoginFailureState(
            isEmailValid: isEmailValid, isPasswordValid: isPasswordValid));


        emit(currentState.copyWith(
          isEmailValid: isEmailValid,
          isPasswordValid: isPasswordValid,
        ));
        return;
      }
      emit(LoginSubmittedState());
      final loginStatus= await _mockLogin(currentState.email, currentState.password);

   if(loginStatus==true){
     emit(LoginSuccessState());
   }
   else{
     emit(LoginFailureState(
       isEmailValid: true,
       isPasswordValid: true,
       errorMessage: "Invalid email or password",
     ));
   }

    }
  }

  bool _validateEmail(String email) {
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return regex.hasMatch(email);
  }
}

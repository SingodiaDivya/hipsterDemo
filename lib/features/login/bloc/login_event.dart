abstract class LoginEvent {}

class EmailChangedEvent extends LoginEvent {
  final String email;
  EmailChangedEvent(this.email);
}

class PasswordChangedEvent extends LoginEvent {
  final String password;
  PasswordChangedEvent(this.password);
}

class LoginSubmittedEvent extends LoginEvent {}

class LoginSuccessEvent extends LoginEvent {}
class LoginFailureEvent extends LoginEvent {}

part of 'login_cubit.dart';

class LoginState {
  LoginStatus status;
  String errorText;

  LoginState({this.status = LoginStatus.initial, this.errorText = ""});
}

enum LoginStatus { initial, loading, error, logged }

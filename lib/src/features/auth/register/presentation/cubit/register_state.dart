part of "register_cubit.dart";

class RegisterState {
  RegisterStatus status;
  String errorText;

  RegisterState({this.status = RegisterStatus.initial, this.errorText = ""});
}

enum RegisterStatus { initial, registering, error, registered }

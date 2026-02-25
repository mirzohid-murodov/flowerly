import 'package:auth_with_strapi/src/core/utils/storageService/storage_service.dart';
import 'package:auth_with_strapi/src/features/auth/login/domain/useCase/login_use_case.dart';
import 'package:bloc/bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.loginUseCase) : super(LoginState());

  LoginUseCase loginUseCase;

  Future<void> login({required String email, required String password}) async {
    emit(LoginState(status: LoginStatus.loading));

    final result = await loginUseCase.call({
      "identifier": email,
      "password": password,
    });

    if (result.isRight) {
      await StorageService.write("token", result.right);
      await StorageService.write("username", email);
      emit(LoginState(status: LoginStatus.logged));
    } else {
      emit(
        LoginState(status: LoginStatus.error, errorText: result.left.message),
      );
    }
  }
}

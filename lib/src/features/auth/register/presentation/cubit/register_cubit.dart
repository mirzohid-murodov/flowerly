import 'package:auth_with_strapi/src/features/auth/register/domain/useCase/register_use_case.dart';
import 'package:bloc/bloc.dart';

import '../../../../../core/utils/storageService/storage_service.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({required this.registerUseCase})
    : super(RegisterState(status: RegisterStatus.initial));

  RegisterUseCase registerUseCase;

  Future<void> register({
    required String fullname,
    required String password,
    required String email,
  }) async {
    try {
      emit(RegisterState(status: RegisterStatus.registering));
      final result = await registerUseCase.call({
        "username": fullname,
        "email": email,
        "password": password,
      });

      if (result.isRight) {
        await StorageService.write("token", result.right);
        await StorageService.write("username", fullname);
        emit(RegisterState(status: RegisterStatus.registered));
      } else {
        emit(
          RegisterState(
            status: RegisterStatus.error,
            errorText: result.left.message,
          ),
        );
      }
    } catch (e) {
      emit(
        RegisterState(status: RegisterStatus.error, errorText: e.toString()),
      );
    }

    // aslida bu yerda, try catch ni keragi yo'q
  }
}

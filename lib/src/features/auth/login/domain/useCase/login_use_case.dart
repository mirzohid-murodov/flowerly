import 'package:auth_with_strapi/src/core/utils/either/either.dart';
import 'package:auth_with_strapi/src/core/utils/failure/failure.dart';
import 'package:auth_with_strapi/src/core/utils/useCase/use_case.dart';
import 'package:auth_with_strapi/src/features/auth/login/domain/repository/login_repository.dart';

class LoginUseCase extends UseCase {
  LoginRepository loginRepository;

  LoginUseCase(this.loginRepository);

  @override
  Future<Either<Failure, dynamic>> call(params) {
    return loginRepository.login(userInfo: params);
  }
}

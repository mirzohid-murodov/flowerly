import 'package:auth_with_strapi/src/features/auth/register/domain/repository/register_repository.dart';
import '../../../../../core/utils/either/either.dart';
import '../../../../../core/utils/failure/failure.dart';
import '../../../../../core/utils/useCase/use_case.dart';

class RegisterUseCase extends UseCase<String, Map<String, dynamic>> {
  RegisterRepository registerRepository;
  RegisterUseCase({required this.registerRepository});

  @override
  Future<Either<Failure, String>> call(Map<String, dynamic> params) {
    return registerRepository.register(userInfo: params);
  }
}
import 'package:auth_with_strapi/src/core/utils/either/either.dart';
import 'package:auth_with_strapi/src/core/utils/failure/failure.dart';
import 'package:auth_with_strapi/src/features/auth/register/data/datasource/register_datasource.dart';
import 'package:auth_with_strapi/src/features/auth/register/domain/repository/register_repository.dart';

class RegisterRepositoryImpl extends RegisterRepository {
  final RegisterDataSource registerDataSource;

  RegisterRepositoryImpl(this.registerDataSource);

  @override
  Future<Either<Failure, String>> register({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      final result = await registerDataSource.register(userInfo: userInfo);
      if (result.isRight) {
        return Right(result.right);
      } else {
        return Left(Failure());
      }
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}

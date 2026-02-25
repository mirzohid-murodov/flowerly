import 'package:auth_with_strapi/src/core/utils/either/either.dart';
import 'package:auth_with_strapi/src/core/utils/failure/failure.dart';
import 'package:auth_with_strapi/src/features/auth/login/data/datasource/login_data_source.dart';
import 'package:auth_with_strapi/src/features/auth/login/domain/repository/login_repository.dart';

class LoginRepoImpl extends LoginRepository{
  LoginDataSource loginDataSource;

  LoginRepoImpl(this.loginDataSource);

  @override
  Future<Either<Failure, String>> login({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      final result = await loginDataSource.login(userInfo: userInfo);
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
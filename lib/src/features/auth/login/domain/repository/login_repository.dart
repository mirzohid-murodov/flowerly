import 'package:auth_with_strapi/src/core/utils/either/either.dart';
import 'package:auth_with_strapi/src/core/utils/failure/failure.dart';

abstract class LoginRepository {
  Future<Either<Failure, String>> login({
    required Map<String, dynamic> userInfo,
  });
}

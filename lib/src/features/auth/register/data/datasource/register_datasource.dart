import 'package:auth_with_strapi/src/core/utils/either/either.dart';
import 'package:auth_with_strapi/src/core/utils/failure/failure.dart';

abstract class RegisterDataSource {
  Future<Either<Failure, String>> register({
    required Map<String, dynamic> userInfo,
  });
}

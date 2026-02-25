import 'dart:async';
import 'dart:io';
import 'package:auth_with_strapi/src/features/auth/register/data/datasource/register_datasource.dart';
import 'package:dio/dio.dart';
import '../../../../../core/utils/either/either.dart';
import '../../../../../core/utils/failure/failure.dart';

class RegisterDataSourceImpl extends RegisterDataSource {
  final Dio client = Dio(BaseOptions(baseUrl: 'http://10.136.118.213:1337'));

  @override
  Future<Either<Failure, String>> register({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      final response = await client.post(
        '/api/auth/local/register',
        data: userInfo,
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {

        return Right(response.data['jwt']);
      } else {
        throw DioException(requestOptions: response.requestOptions);
      }
    } on TimeoutException catch (e) {
      rethrow;
    } on SocketException catch (e) {
      rethrow;
    } on DioException catch (e) {
      rethrow;
    } catch (e, stackTrace) {
      rethrow;
    }
  }
}

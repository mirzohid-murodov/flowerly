import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../../core/utils/either/either.dart';
import '../../../../../core/utils/failure/failure.dart';
import 'login_data_source.dart';

class LoginDataSourceImpl extends LoginDataSource {
  final Dio client = Dio(BaseOptions(baseUrl: 'http://10.136.118.213:1337'));

  @override
  Future<Either<Failure, String>> login({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      final response = await client.post(
        '/api/auth/local',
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

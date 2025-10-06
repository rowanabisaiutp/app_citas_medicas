// features/auth/data/datasources/auth_remote_data_source.dart
import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(LoginRequestModel request);
  Future<Map<String, dynamic>> register(Map<String, dynamic> registerData);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({Dio? dio}) : dio = dio ?? ApiClient.dio;

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      final response = await dio.post(
        'http://192.168.2.106:3000/api/users/login',
        data: request.toJson(),
      );
      
      return LoginResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> register(Map<String, dynamic> registerData) async {
    try {
      final response = await dio.post(
        'http://192.168.2.106:3000/api/users/register',
        data: registerData,
      );
      
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dio.post('http://192.168.2.106:3000/api/users/logout');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  dynamic _handleDioError(DioException error) {
    if (error.response != null) {
      final statusCode = error.response!.statusCode;
      final message = error.response!.data['message'] ?? 'Error desconocido';
      
      switch (statusCode) {
        case 400:
          throw Exception('Credenciales inválidas: $message');
        case 401:
          throw Exception('No autorizado: $message');
        case 500:
          throw Exception('Error del servidor: $message');
        default:
          throw Exception('Error $statusCode: $message');
      }
    } else {
      throw Exception('Error de conexión: ${error.message}');
    }
  }
}
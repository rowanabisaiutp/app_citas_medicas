// core/network/api_client.dart
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

class ApiClient {
  static final Dio _dio = Dio();

  static Dio get dio {
    _dio.options.baseUrl = 'http://192.168.2.106:3000/api/users/login';
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    
    // Agregar interceptores
    _dio.interceptors.addAll([
      AuthInterceptor(),
      LoggingInterceptor(Logger()),
    ]);
    
    return _dio;
  }
}
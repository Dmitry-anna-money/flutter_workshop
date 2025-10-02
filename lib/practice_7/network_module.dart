import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class NetworkModule {
  @singleton
  Dio dio() {
    final options = BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com/');
    final interceptors = [
      LogInterceptor(),
    ];
    return Dio(options)..interceptors.addAll(interceptors);
  }
}

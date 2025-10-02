import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import 'user_response.dart';

part 'user_service.g.dart';

@singleton
@RestApi(baseUrl: '/users')
abstract class UserService {
  @factoryMethod
  factory UserService(Dio dio) = _UserService;

  @GET('/')
  Future<List<UserResponse>> getAll();
}

import 'package:flutter_workshop/practice_7/di.dart';
import 'package:flutter_workshop/practice_7/user_service.dart';

void testApi() async {
  final service = getIt.get<UserService>();
  final users = await service.getAll();
  print(users.map((e) => e.toJson()));
}

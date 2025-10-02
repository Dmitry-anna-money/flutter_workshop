import 'package:flutter_workshop/practice_7/di.config.dart';
import 'package:get_it/get_it.dart' show GetIt;
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit()
void configureApiDependencies() => getIt.init();

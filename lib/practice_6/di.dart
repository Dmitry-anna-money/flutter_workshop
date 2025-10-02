import 'package:flutter_workshop/practice_6/di.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit()
void configureCodeGenDependencies() => getIt.init();

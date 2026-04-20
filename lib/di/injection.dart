import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)
void configureInjection() => $initGetIt(getIt);

// 服务注册示例
@module
abstract class AppModule {
  // 可以在这里注册各种服务
}

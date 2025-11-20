import 'package:get_it/get_it.dart';
import 'package:login_bloc_app/core/network/dio_client.dart';

final sl = GetIt.instance;

void setUpServiceLocator() {
  sl.registerSingleton<DioClient>(DioClient());
}

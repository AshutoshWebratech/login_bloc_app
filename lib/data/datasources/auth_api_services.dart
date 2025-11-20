import 'package:dartz/dartz.dart';
import 'package:login_bloc_app/core/network/dio_client.dart';

import '../../service_locator.dart';

abstract class AuthApiServices {

  Future<Either> signup();
}

class AuthApiServicesImpl extends AuthApiServices {

  @override
  Future<Either> signup() {
    try {
      sl<DioClient>().post(url)
    } catch (e) {

    }
  }

}
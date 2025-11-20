import 'package:dartz/dartz.dart';
import 'package:login_bloc_app/data/models/sign_up_request_params.dart';

import '../../core/usecase/usecase.dart';
import '../../service_locator.dart';
import '../repositories/auth_repo.dart';

class SignupUseCase implements UseCase<Either, SignUpReqParms> {
  @override
  Future<Either> call({SignUpReqParms? param}) async {
    return sl<AuthRepository>().signUp(param!);
  }
}

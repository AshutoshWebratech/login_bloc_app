import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc_app/common/bloc/button/button_state.dart';

import '../../../core/usecase/usecase.dart' show UseCase;

class ButtonStateCubit extends Cubit<ButtonState> {
  ButtonStateCubit() : super(ButtonInitialState());

  void excute({dynamic params, required UseCase usecase}) async {
    try {
      Either result = await usecase.call(params: params);
      result.fold((error) {
        ButtonErrorState(message: error);
      }, (data) {
        emit(ButtonSuccessState());
      });
    } catch (e) {
      emit(ButtonErrorState(message: e.toString()));
    }
  }
}

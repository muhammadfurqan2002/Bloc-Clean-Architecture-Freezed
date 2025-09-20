import 'package:bloc/bloc.dart';
import 'package:bloc_mvvm/repositories/auth/login_repo.dart';
import 'package:bloc_mvvm/services/session_manager/session_controller.dart';
import 'package:bloc_mvvm/utils/enums.dart';
import 'package:bloc_mvvm/views/login/login.dart';
import 'package:meta/meta.dart';

import 'login_event.dart';
import 'login_state.dart';



class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginRepository loginRepository;
  LoginBloc({required this.loginRepository}) : super(LoginState()) {
    on<OnEmailChanged>(_emailChange);
    on<OnPasswordChanged>(_passwordChange);
    on<SubmitEvent>(_login);
  }

  void _passwordChange(OnPasswordChanged event,Emitter<LoginState> emit){
    emit.call(state.copyWith(password: event.password));
  }
  void _emailChange(OnEmailChanged event,Emitter<LoginState> emit){
    emit.call(state.copyWith(email:event.email));
  }
  void _login(SubmitEvent event,Emitter<LoginState> emit)async{
    Map data={
      "email":state.email,
      "password":state.password
    };

    emit.call(state.copyWith(postAPiStatus: PostAPiStatus.loading));
    await loginRepository.login(data).then((val)async{

      await SessionController().saveUserInPreference(val);
      await SessionController().getUserFromPreference();

      emit.call(state.copyWith(message: "Login Successful",postAPiStatus: PostAPiStatus.success));
    }).onError((error,stackTrace){
      print(error);
      emit.call(state.copyWith(message: error.toString(),postAPiStatus: PostAPiStatus.error));
    });
  }

}

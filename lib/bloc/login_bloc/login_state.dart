
import 'package:bloc_mvvm/utils/enums.dart';
import 'package:bloc_mvvm/views/login/login.dart';
import 'package:equatable/equatable.dart';



class LoginState extends Equatable {

  final String email,password,message;
  final PostAPiStatus postAPiStatus;
  const LoginState({
    this.email="",
    this.password="",
    this.message="",
    this.postAPiStatus=PostAPiStatus.initial

  });

  LoginState copyWith({String? email,String? password,String?message,PostAPiStatus?postAPiStatus}){
    return LoginState(
      email:email??this.email,
      password:password??this.password,
      postAPiStatus: postAPiStatus??this.postAPiStatus,
      message: message?? this.message
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [email,password,postAPiStatus,message];

}
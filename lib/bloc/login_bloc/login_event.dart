
import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable{

  const LoginEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}




class OnEmailChanged extends LoginEvent{
  final String email;
  const OnEmailChanged({required this.email});

  @override
  List<Object?> get props => [email];
}
class OnPasswordChanged extends LoginEvent{
  final String password;
  const OnPasswordChanged({required this.password});

  @override
  List<Object?> get props => [password];
}


class SubmitEvent extends LoginEvent{}
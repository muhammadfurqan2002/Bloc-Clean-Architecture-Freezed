
import 'package:bloc_mvvm/model/user.dart';

abstract class LoginRepository{
  Future<UserModel?> login(dynamic data);
}
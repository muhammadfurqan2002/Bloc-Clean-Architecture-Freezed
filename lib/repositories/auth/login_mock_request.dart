import 'package:bloc_mvvm/model/user.dart';
import 'package:bloc_mvvm/repositories/auth/login_repo.dart';

class LoginMockRepository implements LoginRepository{
  Future<UserModel?> login(dynamic data)async{
    await Future.delayed(Duration(seconds: 3));
    final res={'token':"sdf"};
    return UserModel.fromJson(res);
  }
}

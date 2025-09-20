import 'package:bloc_mvvm/config/app_ruls.dart';
import 'package:bloc_mvvm/data/network/network_service_api.dart';
import 'package:bloc_mvvm/model/user.dart';
import 'package:bloc_mvvm/repositories/auth/login_repo.dart';

class LoginHttpRepository implements LoginRepository{
  final _api=NetworkApiService();
  @override
  Future<UserModel?> login(dynamic data)async{
    final res=await _api.getPostAPi(AppUrl.loginApi,data );
    print(res);
    return UserModel.fromJson(res);
  }
}
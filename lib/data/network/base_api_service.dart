abstract class BaseApiService{
  Future<dynamic> getGetAPi(String url);
  Future<dynamic> getPostAPi(String url,var data);
}
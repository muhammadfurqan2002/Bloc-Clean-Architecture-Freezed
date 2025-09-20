import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:bloc_mvvm/data/exceptions/app_exceptions.dart';
import 'package:http/http.dart' as http;
import 'package:bloc_mvvm/data/network/base_api_service.dart';

class NetworkApiService extends BaseApiService {
  @override
  Future getGetAPi(String url) async {
    dynamic responseJson;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      responseJson = returnResponse(response);
      print(response.body);
    } on SocketException {
      throw NoInternetException("No Internet");
    } on TimeoutException {
      throw TimeoutException("Time out try again");
    }catch(e){
      print(e);
    }
    return responseJson;
  }

  @override
  Future getPostAPi(String url, var data) async {
    dynamic responseJson;
    try {
      final response = await http
          .post(Uri.parse(url), body: jsonEncode(data),
        headers: {"Content-Type": "application/json"},
      )
          .timeout(const Duration(seconds: 10));

      responseJson = returnResponse(response);
    } on SocketException {
      throw NoInternetException("No Internet");
    } on TimeoutException {
      throw TimeoutException("Time out try again");
    } catch (e) {
      print("Unexpected error: $e");
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(response.body);
      case 400:
        return jsonDecode(response.body);
      case 401:
        throw UnauthorisedException();
      default:
        throw FetchDataException("Error communicating to server: ${response.statusCode}");
    }
  }
}

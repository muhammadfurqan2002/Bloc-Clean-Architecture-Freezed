abstract class AppExceptions implements Exception{
  final  message;
  final prefix;
  AppExceptions([this.message,this.prefix]);

  @override
  String toString() {
    // TODO: implement toString
    return '$prefix:$message';
  }
}


class NoInternetException extends AppExceptions{
  NoInternetException([String? message]):super(message,'No Internet Connection');
}
class UnauthorisedException extends AppExceptions{
  UnauthorisedException([String? message]):super(message,'You do not have access to it');
}
class RequestTimeOutException extends AppExceptions{
  RequestTimeOutException([String? message]):super(message,'Request Time out');
}
class FetchDataException extends AppExceptions{
  FetchDataException([String? message]):super(message,'');
}

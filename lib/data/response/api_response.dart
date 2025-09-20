import 'package:bloc_mvvm/utils/enums.dart';

class ApiResponse<T>{
  T? data;
  String? message;


  Status? status;

  ApiResponse(this.data,this.message,this.status);

  ApiResponse.loading(): status=Status.loading;
  ApiResponse.completed(this.data): status=Status.completed;
  ApiResponse.error(this.message): status=Status.completed;


  @override
  String toString() {
    return 'ApiResponse{data: $data, message: $message, status: $status}';
  }
}
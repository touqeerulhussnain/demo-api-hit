import 'package:dio/dio.dart';
import '/core/exceptions/api_statuses.dart';
import '/core/utils/dprint.dart';

class AppException implements Exception {
  String title;
  String message;
  Response? response;
  Function()? onOkay;
  AppException({
    required this.message,
    required this.response,
    this.onOkay,
    required this.title,
  }) {
    dprint("Api exception : $message , Response data:${response?.data}");
  }

  // @override
  // String toString() {
  //   return message;
  // }
}

class FetchDataException extends AppException {
  FetchDataException({
    required super.message,
    super.response,
    super.onOkay,
    required super.title ,
  });
}

class NoInternetException extends AppException {
  NoInternetException({
    required super.message ,
    super.response,
    super.onOkay,
    super.title = ApiStatuses.CONNECTION_ERROR,
  });
}

class BadRequestException extends AppException {
  BadRequestException({
    super.message = ApiStatuses.SERVER_ERROR,
    super.response,
    super.onOkay,
    required super.title ,
  });
}

class InternalServerError extends AppException {
  InternalServerError({
   required super.message,
    super.response,
    super.onOkay,
    required super.title,
  });
}

class UnauthorisedException extends AppException {
  UnauthorisedException({
    required super.message ,
    super.response,
    super.onOkay,
    required super.title,
  });
}

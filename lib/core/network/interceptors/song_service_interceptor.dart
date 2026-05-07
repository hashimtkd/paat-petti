import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:paat_petti/main.dart';

class SongServiceInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print("REQUEST STARTED");
    print("URL : ${options.uri}");
    print("METHOD : ${options.method}");

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print("Response recieved");
    print("response status code = ${response.statusCode}");
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String message = "Something went wrong";

    if (err.type == DioExceptionType.connectionTimeout) {
      message = "Connection timeout";
    } else if (err.type == DioExceptionType.connectionError) {
      message = "No internet connection";
    } else if (err.response?.statusCode == 500) {
      message = "Server error";
    }

    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(content: Text(message)),
    );

    print("erroe :${err.message}");
  }
}

import 'dart:developer';
import 'package:dio/dio.dart';

InterceptorsWrapper loggingInterceptor() {
  return InterceptorsWrapper(
    onRequest: (options, handler) {
      log('│ REQUEST');
      log('│ ${options.method} ${options.uri}');
      if (options.queryParameters.isNotEmpty) {
        log('│ Query: ${options.queryParameters}');
      }
      if (options.data != null) {
        log('│ Body: ${options.data}');
      }
      log('│ Headers: ${options.headers}');
      handler.next(options);
    },
    onResponse: (response, handler) {
      log('│ RESPONSE [${response.statusCode}]');
      log('│ ${response.requestOptions.method} ${response.requestOptions.uri}');
      log('│ Data Type: ${response.data.runtimeType}');
      handler.next(response);
    },
    onError: (err, handler) {
      log('│ ERROR [${err.response?.statusCode ?? 'NO STATUS'}]');
      log('│ ${err.requestOptions.method} ${err.requestOptions.uri}');
      log('│ Message: ${err.message}');
      if (err.response?.data != null) {
        log('│ Error Data: ${err.response?.data}');
      }
      handler.next(err);
    },
  );
}

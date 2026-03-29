import 'package:dio/dio.dart';
import 'package:face/core/config/app_env.dart';
import 'package:face/core/utils/logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_client.g.dart';

@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppEnv.compreFaceBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      headers: <String, String>{'x-api-key': AppEnv.compreFaceApiKey},
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        appLog('HTTP -> ${options.method} ${options.uri.path}');
        handler.next(options);
      },
      onResponse: (response, handler) {
        appLog(
          'HTTP <- ${response.statusCode} '
          '${response.requestOptions.uri.path}',
        );
        handler.next(response);
      },
      onError: (error, handler) {
        appLog(
          'HTTP xx ${error.response?.statusCode} '
          '${error.requestOptions.uri.path}',
          error: error,
          stackTrace: error.stackTrace,
        );
        handler.next(error);
      },
    ),
  );

  return dio;
}

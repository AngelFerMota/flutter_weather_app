import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../errors/app_exception.dart';

class DioClient {
  static Dio? _instance;

  static Dio get instance {
    _instance ??= _createDio();
    return _instance!;
  }

  static Dio _createDio() {
    final dio = Dio();

    // Base configuration
    dio.options = BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    );

    // Add API key interceptor
    dio.interceptors.add(_ApiKeyInterceptor());

    // Add logging interceptor in debug mode
    if (AppConfig.isDebug) {
      dio.interceptors.add(_LoggingInterceptor());
    }

    // Add error handling interceptor
    dio.interceptors.add(_ErrorHandlingInterceptor());

    return dio;
  }

  /// Reset the instance (useful for testing)
  static void reset() {
    _instance = null;
  }
}

/// Interceptor to add API key to all requests
class _ApiKeyInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    try {
      options.queryParameters['appid'] = AppConfig.apiKey;
      options.queryParameters['units'] = 'metric'; // Use Celsius
      super.onRequest(options, handler);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: const ConfigurationException(
            'API key not configured',
            'Please set OPENWEATHER_API_KEY in your environment.',
          ),
        ),
      );
    }
  }
}

/// Logging interceptor for debug mode
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('🌐 REQUEST: ${options.method} ${options.uri}');
    if (options.data != null) {
      debugPrint('📤 DATA: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    debugPrint(
      '✅ RESPONSE: ${response.statusCode} ${response.requestOptions.uri}',
    );
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint(
      '❌ ERROR: ${err.response?.statusCode} ${err.requestOptions.uri}',
    );
    debugPrint('❌ MESSAGE: ${err.message}');
    super.onError(err, handler);
  }
}

/// Error handling interceptor
class _ErrorHandlingInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Convert DioException to AppException
    final appException = NetworkException.fromDioException(err);
    
    // Create a new DioException with our custom error
    final newError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      error: appException,
      type: err.type,
    );
    
    super.onError(newError, handler);
  }
}

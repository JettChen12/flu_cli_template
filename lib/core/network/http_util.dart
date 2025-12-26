import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
class HttpUtil {
  static final HttpUtil _instance = HttpUtil._internal();
  factory HttpUtil() => _instance;
  late final Dio _dio;
  bool _configured = false;
  HttpUtil._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: 'https://www.wanandroid.com',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: false,
        responseHeader: false,
        error: true,
        logPrint: (obj) => debugPrint(obj.toString()),
      ));
    }
  }
  void configure({
    String? baseUrl,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Map<String, dynamic>? headers,
    List<Interceptor>? interceptors,
    ResponseParser? responseParser,
  }) {
    if (_configured) {
      debugPrint('⚠️ HttpUtil 已经配置过，重复配置可能导致问题');
    }
    if (baseUrl != null) {
      _dio.options.baseUrl = baseUrl;
    }
    if (connectTimeout != null) {
      _dio.options.connectTimeout = connectTimeout;
    }
    if (receiveTimeout != null) {
      _dio.options.receiveTimeout = receiveTimeout;
    }
    if (headers != null) {
      _dio.options.headers.addAll(headers);
    }
    if (interceptors != null) {
      _dio.interceptors.addAll(interceptors);
    }
    if (responseParser != null) {
      _responseParser = responseParser;
    }
    _configured = true;
    debugPrint('✅ HttpUtil 配置完成: ${_dio.options.baseUrl}');
  }
  ResponseParser? _responseParser;
  CancelToken createCancelToken() => CancelToken();
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  Future<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  Future<void> download(
    String url,
    String savePath, {
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    try {
      await _dio.download(
        url,
        savePath,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  Future<T> upload<T>(
    String path,
    FormData data, {
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        onSendProgress: onSendProgress,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  T _parseResponse<T>(dynamic json) {
    if (_responseParser != null) {
      return _responseParser!(json);
    }
    if (json is Map && (json.containsKey('code') || json.containsKey('errorCode'))) {
      final code = json['code'] ?? json['errorCode'];
      final message = json['message'] ?? json['errorMsg'] ?? '服务器错误';
      if (code == 200 || code == 0) {
        return json['data'] as T;
      } else {
        throw ServerException(message, code: code is int ? code : null);
      }
    }
    return json as T;
  }
  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkException('连接超时，请检查网络设置');
      case DioExceptionType.sendTimeout:
        return NetworkException('请求超时，请稍后重试');
      case DioExceptionType.receiveTimeout:
        return NetworkException('响应超时，请稍后重试');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        return ServerException('服务器错误 ($statusCode)');
      case DioExceptionType.cancel:
        return NetworkException('请求已取消');
      case DioExceptionType.connectionError:
        return NetworkException('网络连接失败，请检查网络');
      default:
        return NetworkException(e.message ?? '未知错误');
    }
  }
}
class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
  @override
  String toString() => message;
}
class ServerException implements Exception {
  final String message;
  final int? code;
  ServerException(this.message, {this.code});
  @override
  String toString() => code != null ? '[$code] $message' : message;
}
typedef ResponseParser = T Function<T>(dynamic json);


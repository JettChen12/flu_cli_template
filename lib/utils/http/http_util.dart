import 'package:dio/dio.dart';

/// HTTP 工具类
/// 封装 Dio，提供统一的网络请求接口
class HttpUtil {
  static HttpUtil? _instance;
  late Dio _dio;

  HttpUtil._internal();

  /// 获取单例
  factory HttpUtil() {
    _instance ??= HttpUtil._internal();
    return _instance!;
  }

  /// 初始化配置
  static void init({
    required String baseUrl,
    Duration connectTimeout = const Duration(seconds: 30),
    Duration receiveTimeout = const Duration(seconds: 30),
    Map<String, dynamic>? headers,
    List<Interceptor>? interceptors,
  }) {
    final instance = HttpUtil();
    instance._dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        headers: headers,
      ),
    );

    // 添加拦截器
    if (interceptors != null) {
      instance._dio.interceptors.addAll(interceptors);
    }
  }

  /// 获取 Dio 实例
  Dio get dio => _dio;

  /// 创建 CancelToken
  CancelToken createCancelToken() => CancelToken();

  /// GET 请求
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// POST 请求
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// PUT 请求
  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// DELETE 请求
  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// 下载文件
  Future<Response> download(
    String urlPath,
    String savePath, {
    ProgressCallback? onProgress,
    CancelToken? cancelToken,
    Options? options,
  }) async {
    return await _dio.download(
      urlPath,
      savePath,
      onReceiveProgress: onProgress,
      cancelToken: cancelToken,
      options: options,
    );
  }

  /// 上传文件
  Future<Response> upload(
    String path,
    FormData formData, {
    ProgressCallback? onProgress,
    CancelToken? cancelToken,
    Options? options,
  }) async {
    return await _dio.post(
      path,
      data: formData,
      onSendProgress: onProgress,
      cancelToken: cancelToken,
      options: options,
    );
  }
}

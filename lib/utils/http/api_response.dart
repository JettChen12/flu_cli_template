/// API 响应包装类
/// 统一处理成功和失败的响应
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final int? code;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.code,
  });

  /// 成功响应
  factory ApiResponse.success(T data, {String? message}) {
    return ApiResponse(
      success: true,
      data: data,
      message: message ?? '请求成功',
      code: 200,
    );
  }

  /// 失败响应
  factory ApiResponse.error(String message, {int? code}) {
    return ApiResponse(
      success: false,
      message: message,
      code: code ?? -1,
    );
  }

  /// 判断是否成功
  bool get isSuccess => success && data != null;

  /// 判断是否失败
  bool get isError => !success;
}

class ApiResponse<T> {
  final int code;
  final String message;
  final T? data;
  ApiResponse({
    required this.code,
    required this.message,
    this.data,
  });
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      code: json['code'] as int,
      message: json['message'] as String? ?? '',
      data: fromJsonT != null && json['data'] != null
          ? fromJsonT(json['data'])
          : json['data'] as T?,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'data': data,
    };
  }
  bool get isSuccess => code == 200 || code == 0;
  @override
  String toString() {
    return 'ApiResponse(code: $code, message: $message, data: $data)';
  }
}


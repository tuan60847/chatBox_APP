class ApiResponse<T> {
  final int? statusCode;
  final String? message;
  final T? data;
  final bool? success;

  const ApiResponse({this.statusCode, this.message, this.data, this.success});

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json)? fromJsonT,
  ) {
    return ApiResponse<T>(
      statusCode: json['statusCode'] as int?,
      message: json['message'] as String?,
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'] as T,
    );
  }

  Map<String, dynamic> toJson(Object? Function(T value)? toJsonT) {
    return {
      'statusCode': statusCode,
      'message': message,
      'success': success,
      'data': data == null
          ? null
          : toJsonT != null
          ? toJsonT(data as T)
          : data,
    };
  }
}

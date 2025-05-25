class ErrorResponse {
  bool? status;
  Map<String, List<String>>? errors;
  String? message;

  ErrorResponse({this.status, this.errors, this.message});

  factory ErrorResponse.fromJson(Map<String, dynamic> json) {
    final Map<String, List<String>> parsedErrors = {};

    if (json['errors'] != null && json['errors'] is Map<String, dynamic>) {
      json['errors'].forEach((key, value) {
        if (value is List) {
          parsedErrors[key] = List<String>.from(value.map((e) => e.toString()));
        }
      });
    }

    return ErrorResponse(
      status: json['status'],
      errors: parsedErrors.isNotEmpty ? parsedErrors : null,
      message: json['message'], // دعم رسائل بسيطة أيضاً
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'errors': errors,
      'message': message,
    };
  }

  /// احصل على أول رسالة خطأ
  String get firstErrorMessage {
    if (errors != null && errors!.isNotEmpty) {
      final firstKey = errors!.keys.first;
      final firstMessages = errors![firstKey];
      if (firstMessages != null && firstMessages.isNotEmpty) {
        return firstMessages.first;
      }
    }
    return message ?? 'Something went wrong';
  }
}

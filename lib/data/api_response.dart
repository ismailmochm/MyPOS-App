class ApiResponse {
  final String message;
  final dynamic data;

  ApiResponse({required this.message, this.data});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(message: json['message'] ?? '', data: json['data']);
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'data': data};
  }

  @override
  String toString() => "message: $message, data: $data";
}

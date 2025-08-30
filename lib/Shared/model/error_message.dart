class ErrorMessage {
  String? message;
  String? error;
  int? statusCode;
  ErrorMessage({this.message, this.error, this.statusCode});

  ErrorMessage.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    error = json['error'];
    statusCode = json['status_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['error'] = this.error;
    return data;
  }
}

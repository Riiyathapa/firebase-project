class LoginResponseModel {
  int? status;
  String? message;
  LoginData? data;
  String? timestamp;

  LoginResponseModel({
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    message = json["message"];
    timestamp = json["timestamp"];

    data = json["data"] != null
        ? LoginData.fromJson(json["data"])
        : null;
  }
}

class LoginData {
  String? token;
  int? userId;
  int? teacherId;
  int? studentId;
  List<String>? roles;

  LoginData({
    this.token,
    this.userId,
    this.teacherId,
    this.studentId,
    this.roles,
  });

  LoginData.fromJson(Map<String, dynamic> json) {
    token = json["token"];
    userId = json["userId"];
    teacherId = json["teacherId"];
    studentId = json["studentId"];

    if (json["roles"] != null) {
      roles = List<String>.from(json["roles"]);
    }
  }
}
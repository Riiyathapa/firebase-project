import 'package:firebase_implementation/features/home%20page/login/model/logbook_model.dart';

class LogbookResponseModel {
  int? status;
  String? message;
   LogbookModel? data;
  String? timestamp;

  LogbookResponseModel({
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  LogbookResponseModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    message = json["message"];
    timestamp = json["timestamp"];

    data = json["data"] != null
        ? LogbookModel.fromJson(json["data"])
        : null;
  }
}
class GetLogbookResponseModel {
  int? status;
  String? message;
  List<LogbookModel>? data;
  String? timestamp;

  GetLogbookResponseModel({
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetLogbookResponseModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    message = json["message"];
    timestamp = json["timestamp"];

    if (json["data"] != null) {
      data = (json["data"] as List)
          .map(
            (item) => LogbookModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList();
    } else {
      data = [];
    }
  }
}



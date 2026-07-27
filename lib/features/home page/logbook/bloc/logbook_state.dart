import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_response_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class LogbookState extends Equatable {
  final StatusUtil status;
  final LogbookResponseModel? logbookResponse;
  final String? message;
  final List<LogbookModel> logBookList;
  final StatusUtil deleteStatus;
  final StatusUtil updateStatus;
    final StatusUtil createStatus;

  const LogbookState({
    this.status = StatusUtil.initial,
    this.logbookResponse,
    this.message,
    this.logBookList = const [],
    this.deleteStatus = StatusUtil.initial,
    this.updateStatus=StatusUtil.initial,
    this.createStatus=StatusUtil.initial,
  });

  LogbookState copyWith({
    StatusUtil? status,
    LogbookResponseModel? logbookResponse,
    String? message,
    List<LogbookModel>? logBookList,
    StatusUtil? deleteStatus,
    StatusUtil? updateStatus,
    StatusUtil? createStatus,
  
  }) {
    return LogbookState(
      status: status ?? this.status,
      logbookResponse: logbookResponse ?? this.logbookResponse,
      message: message ?? this.message,
      logBookList: logBookList ?? this.logBookList,
      deleteStatus: deleteStatus ??this.deleteStatus,
      updateStatus: updateStatus ?? this.updateStatus,
        createStatus: createStatus ?? this.createStatus,
    );
  }

  @override
  List<Object?> get props => [
    status,
    logbookResponse,
    message,
    logBookList,
    deleteStatus,
    updateStatus,
    createStatus,
  ];
}

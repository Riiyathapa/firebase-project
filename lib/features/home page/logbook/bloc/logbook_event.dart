import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_request_model.dart';

class LogBookEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LogBookButtonEvent extends LogBookEvent {
  final String faculty;
  final String semester;
  final String unitNumber;
  final String topic;
  final String teachingLearningActivities;
  final String teachingMaterials;
  final int numberOfPresentStudents;
  final String remarks;

  LogBookButtonEvent({
    required this.faculty,
    required this.semester,
    required this.unitNumber,
    required this.topic,
    required this.teachingLearningActivities,
    required this.teachingMaterials,
    required this.numberOfPresentStudents,
    required this.remarks,
  });

  @override
  List<Object?> get props => [
    faculty,
    semester,
    unitNumber,
    topic,
    teachingLearningActivities,
    teachingMaterials,
    numberOfPresentStudents,
    remarks,
  ];
}

class GetlogBookEvent extends LogBookEvent {}

class CreateLogBookButtonEvent extends LogBookEvent {
  final LogbookRequestModel request;
  CreateLogBookButtonEvent({required this.request});

  @override
  List<Object?> get props => [request];
}

class DeleteLogBookEvent extends LogBookEvent {
  final int id;
  DeleteLogBookEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class UpdateLogBookEvent extends LogBookEvent {
  final int id;
  final LogbookRequestModel request;
  final updatedList;
  UpdateLogBookEvent({required this.id, required this.request,this.updatedList});

  @override
  List<Object> get props => [id];
}

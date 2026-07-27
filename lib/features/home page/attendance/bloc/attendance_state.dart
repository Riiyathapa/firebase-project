import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/assignment_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class TeacherAssignedState extends Equatable {
  final StatusUtil status;
  final String? message;
   final List<TeacherAssignmentModel> teacherassignedList;
 
  const TeacherAssignedState({
    this.status = StatusUtil.initial,
      this.message,
    required this.teacherassignedList,
 
  });

  TeacherAssignedState copyWith({
    StatusUtil? status,
    String? message,
    List<TeacherAssignmentModel>? teacherassignedList,
  
  }) {
    return TeacherAssignedState(
      status: status ?? this.status,
      message: message ?? this.message,
      teacherassignedList: teacherassignedList ?? this.teacherassignedList,
     
    );
  }

  @override
  List<Object?> get props => [
    status,
    teacherassignedList,
    message,
   
  ];
}

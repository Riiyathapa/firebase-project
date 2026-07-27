import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_event.dart';
import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_state.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_event.dart' hide DeleteLogBookEvent, UpdateLogBookEvent;
import 'package:firebase_implementation/features/home%20page/login/model/logbook_request_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/logbook_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogbookBloc extends Bloc<LogBookEvent, LogbookState> {
  final LogbookService logbookService;

  LogbookBloc(this.logbookService) : super(LogbookState()) {
    on<LogBookButtonEvent>((event, emit) async {
      emit(state.copyWith(status: StatusUtil.loading, message: null));

      try {
        final response = await logbookService.createlogbooks(
          LogbookRequestModel(
            faculty: event.faculty,
            semester: event.semester,
            unitNumber: event.unitNumber,
            topic: event.topic,
            teachingLearningActivities: event.teachingLearningActivities,
            teachingMaterials: event.teachingMaterials,
            numberOfPresentStudents: event.numberOfPresentStudents,
            remarks: event.remarks,
          ),
        );

        emit(
          state.copyWith(
            status: StatusUtil.success,
            logbookResponse: response.data,
          ),
        );
      } catch (e) {
        emit(state.copyWith(status: StatusUtil.failure, message: e.toString()));
      }
    });

    on<GetlogBookEvent>((event, emit) async {
      emit(state.copyWith(status: StatusUtil.loading, message: null));
      final response = await logbookService.getLogBooks();

      emit(
        state.copyWith(status: response.type, logBookList: response.data ?? []),
      );
    });

    on<CreateLogBookButtonEvent>((event, emit) async {
      emit(state.copyWith(createStatus: StatusUtil.loading, message: null));
      final response = await logbookService.createlogbooks(event.request);

      if (response.type == StatusUtil.success) {
        emit(
          state.copyWith(
            createStatus: StatusUtil.success,
            logbookResponse: response.data,
          ),
        );
      } else {
        emit(
          state.copyWith(
            createStatus: StatusUtil.failure,
             message: response.message),
        );
      }
    });

    on<DeleteLogBookEvent>((event, emit) async {
      emit(state.copyWith(deleteStatus: StatusUtil.loading, message: null));
      final response = await logbookService.deletelogbooks(event.id);

      if (response.type == StatusUtil.success) {
        final updatedList = state.logBookList
            .where((item) => item.id != event.id)
            .toList();
        emit(
          state.copyWith(
            deleteStatus: StatusUtil.success,
             message: response.message,
             logBookList: updatedList,
             ),
        );
  } else {
        emit(
          state.copyWith(
            deleteStatus: StatusUtil.failure,
            message: response.message,
          ),
        );
      }
    });

    on<UpdateLogBookEvent>((event, emit) async {
      emit(state.copyWith(updateStatus: StatusUtil.loading,message: null));
      final response = await logbookService.updatelogbooks(
        event.id,
        event.request,
      );
      if (response.type == StatusUtil.success && response.data != null ) {
        final updatedList = state.logBookList.map((item) {
          return item.id == event.id ? response.data! : item;
        }).toList();

        emit(
          state.copyWith(
            updateStatus: StatusUtil.success,
            logBookList: updatedList,
            message: response.message,
          ),
        );
      } else {
        emit(
          state.copyWith(
            updateStatus: StatusUtil.failure,
            message: response.message,
          ),
        );
      }
    });
  }
}   
    

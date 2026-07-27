import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_bloc.dart';
import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_event.dart';
import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_state.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_request_model.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart' show RouteGenerator;
import 'package:firebase_implementation/shared_widget/custom_dropdownbutton.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/helper.dart';
import 'package:firebase_implementation/utils/injection_container.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateLogBookPage extends StatelessWidget {
  CreateLogBookPage({super.key, this.editItem});
  final LogbookModel? editItem;

  final _formKey = GlobalKey<FormState>();

  late final unitController = TextEditingController(
    text: editItem?.unitNumber ?? '',
  );
  late final topicController = TextEditingController(
    text: editItem?.topic ?? '',
  );
  late final presentController = TextEditingController(
    text: editItem?.numberOfPresentStudents?.toString() ?? '',
  );
  late final remarksController = TextEditingController(
    text: editItem?.remarks ?? '',
  );

  late String? selectedActivity = editItem?.teachingLearningActivities;
  late String? selectedMaterial = editItem?.teachingMaterials;
  late String? selectedFaculty;
  late String? selectedSemester;
  List<String> facultyList = ['BCA', 'BBA', 'CSIT', 'BITM', 'BHM'];
  List<String> semesterList = [
    'I',
    'II',
    'III',
    'IV',
    'V',
    'VI',
    'VII',
    'VIII',
  ];

  List<String> teachingList = [
    'Lecture and Discussion',
    'Group Discussion',
    'Demonstration',
    'Project Work',
  ];
  List<String> teachingmaterialsList = [
    'PPT and Whiteboard',
    'Teaching note',
    'Projector',
    'Textbook',
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LogbookBloc>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.chevron_left, color: Colors.black87, size: 28),
          ),
          centerTitle: true,
          title: Text(
            "Create Log Book",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        body: BlocConsumer<LogbookBloc, LogbookState>(
          listener: (context, state) {
            final relevantStatus = editItem != null
                ? state.updateStatus
                : state.createStatus;
            if (relevantStatus == StatusUtil.success) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Success"),
                  content: Text(
                    state.logbookResponse?.message ?? "Log book created",
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        RouteGenerator.navigateToPageWithoutStack(
                          context,
                          Routes.logbookRoutes,
                        );
                      },
                      child: Text(
                        "OK",
                        style: TextStyle(color: Color(0xffcf342f)),
                      ),
                    ),
                  ],
                ),
              );
            } else if (state.status == StatusUtil.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message ?? "Something went wrong"),
                ),
              );
            }
          },
          builder: (context, state) {
            final relevantStatus = editItem != null
                ? state.updateStatus
                : state.createStatus;
            return Stack(
              children: [
                ui(context),
                relevantStatus == StatusUtil.loading
                    ? backdropFilter(context)
                    : SizedBox(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget ui(BuildContext context) => SingleChildScrollView(
    padding: EdgeInsets.all(16),
    child: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "BCA - I Semester",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xffcf342f),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 16),
          CustomDropdownbutton(
            list: semesterList,
            onChanged: (value) {
              selectedSemester = value;
            },
            labelText: semesterStr,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),
          SizedBox(height: 16),

          CustomDropdownbutton(
            list: facultyList,
            onChanged: (value) {
              selectedFaculty = value;
            },
            labelText: facultyStr,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),

          CustomTextfieldForm(
            controller: unitController,
            labelText: unitnumberStr,
            validator: (value) {
              if (value == null || value.isEmpty) return unitverificationStr;
              return null;
            },
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),
          SizedBox(height: 16),

          CustomTextfieldForm(
            controller: topicController,
            labelText: topicStr,
            validator: (value) {
              if (value == null || value.isEmpty) return topicverificationStr;
              return null;
            },
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),
          SizedBox(height: 16),

          CustomDropdownbutton(
            list: teachingList,
            labelText: teachingStr,

            onChanged: (value) {
              selectedActivity = value;
            },
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),
          SizedBox(height: 16),

          CustomDropdownbutton(
            list: teachingmaterialsList,
            labelText: teachingmaterialsStr,

            onChanged: (value) {
              selectedMaterial = value;
            },
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),
          SizedBox(height: 16),

          CustomTextfieldForm(
            controller: presentController,
            labelText: presentNumberStr,
            validator: (value) {
              if (value == null || value.isEmpty)
                return "Present students required";
              if (int.tryParse(value) == null)
                return presentnumberverificationStr;
              return null;
            },
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),
          SizedBox(height: 16),

          CustomTextfieldForm(
            controller: remarksController,
            labelText: remarksStr,
            validator: (value) {
              if (value == null || value.isEmpty) return remarksverificationStr;
              return null;
            },
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.purple),
            ),
          ),
          SizedBox(height: 32),
          CustomElevated(
            text: editItem != null ? updateStr : createStr,
            backgroundColor: Color(0xffcf342f),
            borderRadius: 8,
            height: 52,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                if (editItem != null) {
                  context.read<LogbookBloc>().add(
                    UpdateLogBookEvent(
                      id: editItem!.id ?? 0,
                      request: LogbookRequestModel(
                        faculty: "BCA",
                        semester: "I Semester",
                        unitNumber: unitController.text,
                        topic: topicController.text,
                        teachingLearningActivities: selectedActivity ?? '',
                        teachingMaterials: selectedMaterial ?? '',
                        numberOfPresentStudents:
                            int.tryParse(presentController.text) ?? 0,
                        remarks: remarksController.text,
                      ),
                    ),
                  );
                } else {
                  context.read<LogbookBloc>().add(
                    CreateLogBookButtonEvent(
                      request: LogbookRequestModel(
                        faculty: "BCA",
                        semester: "I Semester",
                        unitNumber: unitController.text,
                        topic: topicController.text,
                        teachingLearningActivities: selectedActivity ?? '',
                        teachingMaterials: selectedMaterial ?? '',
                        numberOfPresentStudents:
                            int.tryParse(presentController.text) ?? 0,
                        remarks: remarksController.text,
                      ),
                    ),
                  );
                }
              }
            },
          ),
        ],
      ),
    ),
  );
}

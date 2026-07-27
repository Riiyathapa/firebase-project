import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_bloc.dart';
import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_event.dart';
import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_state.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_model.dart';
import 'package:firebase_implementation/features/home%20page/presentation/create_logbook.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/utils/helper.dart';
import 'package:firebase_implementation/utils/injection_container.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class LogBook extends StatelessWidget {
  LogBook({super.key});

  // final List<LogbookModel> logBookList = [
  //   LogbookModel(
  //     faculty: "BCA",
  //     semester: "I Semester",
  //     unitNumber: "Unit 1",
  //     topic: "Introduction to Programming",
  //     teachingLearningActivities: "Lecture and Discussion",
  //     teachingMaterials: "PPT and Whiteboard",
  //     numberOfPresentStudents: 38,
  //     remarks: "Students actively participated in the class",
  //   ),
  //   LogbookModel(
  //     faculty: "BCA",
  //     semester: "I Semester",
  //     unitNumber: "Unit 2",
  //     topic: "Variables and Data Types",
  //     teachingLearningActivities: "Group Discussion",
  //     teachingMaterials: "Textbook",
  //     numberOfPresentStudents: 35,
  //     remarks: "Good engagement",
  //   ),
  // ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LogbookBloc>()..add(GetlogBookEvent()),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: InkWell(
            onTap: () => RouteGenerator.navigateToPageWithoutStack(
              context,
              Routes.homepageRoutes,
            ),
            child: Icon(Icons.chevron_left, color: Colors.black87, size: 28),
          ),
          centerTitle: true,
          title: Text(
            "Log Book",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.download_outlined, color: Colors.black87),
            ),
          ],
        ),
        body: BlocConsumer<LogbookBloc, LogbookState>(
          listener: (context, state) {
            if (state.deleteStatus == StatusUtil.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message ?? "Deleted")),
              );
              RouteGenerator.navigateToPageWithoutStack(
                context,
                Routes.logbookRoutes,
              );
            } else if (state.deleteStatus == StatusUtil.failure) {
              displaySnackBar(state.message ?? deleteFailedStr, context);
            }
          },
          builder: (context, state) {
            if (state.status == StatusUtil.loading) {
              return _buildShimmerList();
            }
            if (state.status == StatusUtil.failure) {
              return Center(child: Text(state.message ?? messageStr));
            }
            if (state.logBookList.isEmpty) {
              return Center(child: Text(nologbookStr));
            }

            return ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: state.logBookList.length,
              itemBuilder: (context, index) {
                final LogbookModel item = state.logBookList[index];

                return Card(
                  margin: EdgeInsets.only(bottom: 16),
                  elevation: 4,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                    side: BorderSide(
                      color: index == 0 ? Colors.purpleAccent : Colors.white,
                      width: index == 0 ? 3 : 0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: SafeArea(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  ("Unit: ${item.unitNumber ?? ""}"),
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Color(0xffcf342f),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Spacer(),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                       Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            CreateLogBookPage(editItem: item),
                                      ),
                                    );
                                      },
                                      icon: Icon(Icons.edit),
                                      color: Colors.red,
                                    ),
                                  ],
                                ),
                                SizedBox(width: 14),
                                IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (dialogcontext) {
                                        return AlertDialog(
                                          title: Text(deleteStr),
                                          content: Text(delvalidateStr),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(dialogcontext);
                                              },
                                              child: Text(cancelStr),
                                            ),
                                            ElevatedButton(
                                              onPressed: () {
                                                Navigator.pop(dialogcontext);
                                                context.read<LogbookBloc>().add(
                                                  DeleteLogBookEvent(
                                                    id: item.id ?? 0,
                                                  ),
                                                );
                                              },
                                              child: Text(deleteStr),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                    size: 22,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 8),
                            Text(
                              "${item.faculty ?? ""} - ${item.semester ?? ""}",
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              item.topic ?? "",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              teachinglearnactStr,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              item.teachingLearningActivities ?? "",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Teaching materials",
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              item.teachingMaterials ?? "",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Present students",
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              "${item.numberOfPresentStudents ?? ""}",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Remarks",
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              item.remarks ?? "",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xffcf342f),
          onPressed: () {
            RouteGenerator.navigateToPage(context, Routes.createlogbookRoutes);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}

Widget _buildShimmerList() {
  return ListView.builder(
    itemCount: 5,
    itemBuilder: (_, __) => Shimmer(
      duration: Duration(seconds: 7),
      interval: Duration(seconds: 500),
      color: Colors.white,
      colorOpacity: 0.5,
      enabled: true,
      direction: ShimmerDirection.fromLTRB(),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 80,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
  );
}

class LogbookRequestModel {
  String? topic;
  String? teachingLearningActivities;
  String? teachingMaterials;
  String? remarks;
  String? unitNumber;
  int? numberOfPresentStudents;
  String? faculty;
  String? semester;

   LogbookRequestModel({
    this.topic,
    this.teachingLearningActivities,
    this.teachingMaterials,
    this.remarks,
    this.unitNumber,
    this.numberOfPresentStudents,
    this.faculty,
    this.semester,
  });

  LogbookRequestModel.fromJson(Map<String, dynamic> json) {
    topic = json["topic"];
    teachingLearningActivities = json["teachingLearningActivities"];
    teachingMaterials = json["teachingMaterials"];
    remarks = json["remarks"];
    unitNumber = json["unitNumber"];
    numberOfPresentStudents = json["numberOfPresentStudents"];
    faculty = json["faculty"];
    semester = json["semester"];
  }

  Map<String, dynamic> toJson() {
    return {
      "topic": topic,
      "teachingLearningActivities": teachingLearningActivities,
      "teachingMaterials": teachingMaterials,
      "remarks": remarks,
      "unitNumber": unitNumber,
      "numberOfPresentStudents": numberOfPresentStudents,
      "semester": semester,
      "faculty": faculty,
    };
  }
}

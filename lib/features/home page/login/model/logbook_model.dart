class LogbookModel {
  int? id;
  String? faculty;
  String? semester;
  String? unitNumber;
  String? topic;
  String? teachingLearningActivities;
  String? teachingMaterials;
  int? numberOfPresentStudents;
  String? remarks;
  String? teacherName;
  String? createdAt;

  LogbookModel(
      {this.id,
      this.faculty,
      this.semester,
      this.unitNumber,
      this.topic,
      this.teachingLearningActivities,
      this.teachingMaterials,
      this.numberOfPresentStudents,
      this.remarks,
   
      this.createdAt});

  LogbookModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    faculty = json['faculty'];
    semester = json['semester'];
    unitNumber = json['unitNumber'];
    topic = json['topic'];
    teachingLearningActivities = json['teachingLearningActivities'];
    teachingMaterials = json['teachingMaterials'];
    numberOfPresentStudents = json['numberOfPresentStudents'];
    remarks = json['remarks'];
    teacherName = json['teacherName'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['faculty'] = this.faculty;
    data['semester'] = this.semester;
    data['unitNumber'] = this.unitNumber;
    data['topic'] = this.topic;
    data['teachingLearningActivities'] = this.teachingLearningActivities;
    data['teachingMaterials'] = this.teachingMaterials;
    data['numberOfPresentStudents'] = this.numberOfPresentStudents;
    data['remarks'] = this.remarks;
    data['teacherName'] = this.teacherName;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

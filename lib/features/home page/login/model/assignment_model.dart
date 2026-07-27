class TeacherAssignmentModel {
  int? id;
  int? teacherAssignmentId;
  int? teacherId;
  String? teacherName;
  int? facultyId;
  String? facultyName;
  int? semesterId;
  String? semesterName;
  int? subjectId;
  String? subjectName;

  TeacherAssignmentModel({
    this.id,
    this.teacherAssignmentId,
    this.teacherId,
    this.teacherName,
    this.facultyId,
    this.facultyName,
    this.semesterId,
    this.semesterName,
    this.subjectId,
    this.subjectName,
  });

  TeacherAssignmentModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    teacherAssignmentId = json['teacherAssignmentId'];
    teacherId = json['teacherId'];
    teacherName = json['teacherName'];
    facultyId = json['facultyId'];
    facultyName = json['facultyName'];
    semesterId = json['semesterId'];
    semesterName = json['semesterName'];
    subjectId = json['subjectId'];
    subjectName = json['subjectName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['teacherAssignmentId'] = this.teacherAssignmentId;
    data['teacherId'] = this.teacherId;
    data['teacherName'] = this.teacherName;
    data['facultyId'] = this.facultyId;
    data['facultyName'] = this.facultyName;
    data['semesterId'] = this.semesterId;
    data['semesterName'] = this.semesterName;
    data['subjectId'] = this.subjectId;
    data['subjectName'] = this.subjectName;
    return data;
  }
}

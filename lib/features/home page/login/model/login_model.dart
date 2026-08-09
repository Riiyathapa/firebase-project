class Loginmodel {
  String? emailaddress;
  String? password;

  Loginmodel({this.emailaddress, this.password});

  Loginmodel.fromJson(Map<String, dynamic> json) {
    emailaddress = json['emailaddress'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['emailaddress'] = this.emailaddress;
    data['password'] = this.password;
    return data;
  }
}

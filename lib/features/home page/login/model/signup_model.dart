class Signupmodel {
  String? username;
  String? email;
  String? password;
  String? confirmPassword;

  Signupmodel({
    this.username,
    this.email,
    this.password,
    this.confirmPassword,
  });

  Signupmodel.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    email = json['email'];
    password = json['password'];
    confirmPassword = json['confirmPassword'];
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
    };
  }
}
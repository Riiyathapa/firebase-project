class Api {
  static const String baseUrl =
      "https://4f53-2400-1a00-3b8e-d0eb-e076-5c76-9108-efd.ngrok-free.app";
  static const String register = "$baseUrl/api/auth/register";
  static const String login = "$baseUrl/api/auth/login";
  static const String logbook = "$baseUrl/api/log-books";
  static const String getlogbook = "$baseUrl/api/log-books";
  static const String deletelogbook = "$baseUrl/api/log-books/";
  static const String attendancefaculty =
      "baseUrl//api/admin/teacher-assignments/teacher/{teacherId} ";
}

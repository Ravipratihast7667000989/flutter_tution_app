class RestApi {
  static const String baseUrl = "http://10.188.16.250:5000/api/auth";

  static const String login = "$baseUrl/login";
  static const String register = "$baseUrl/register";
  static const String sendOtp = "$baseUrl/send-otp";
  static const String createOrder = "$baseUrl/create-order";
  static const String verifyPayment = "$baseUrl/verify-payment";
  static const String attendance = "$baseUrl/attendence";
  static const String getAllStudentAttendance = "$baseUrl/all-students-attendance";


}
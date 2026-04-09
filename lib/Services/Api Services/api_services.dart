import 'dart:io';
import 'package:http/http.dart' as http;


class ApiService {

  static Future<bool> registerUser({
    required Map<String, String> body,
    required File imageFile,
    required dynamic firstnameController,
    required dynamic lastnameController,
    required dynamic phoneNumberController,
    required dynamic emailController,
    required dynamic passwordController,
    required File image,
  }) async {
    var uri = Uri.parse("http://localhost:5000/api/register");

    var request = http.MultipartRequest('POST', uri);
    request.fields.addAll(body);
    // Text fields
    request.fields.addAll({
      'firstname': firstnameController.text.trim(),
      'lastname': lastnameController.text.trim(),
      'phoneNumber': phoneNumberController.text.trim(),
      'email': emailController.text.trim(),
      'password': passwordController.text.trim(),
    });

    // Image
    request.files.add(
      await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
      ),
    );

    var response = await request.send();

    return response.statusCode == 200;

  }

}

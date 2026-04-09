import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../Model/Message Model/message_model.dart';


class ApiService {
  static Future<List<MessageModel>> getMessages(
      String senderId,
      String receiverId,
      ) async {
    final response = await http.get(
      Uri.parse(
        "http://YOUR_IP:5000/api/messages/$senderId/$receiverId",
      ),
    );

    final data = jsonDecode(response.body);

    return List<MessageModel>.from(
      data.map((e) => MessageModel.fromJson(e)),
    );
  }
}
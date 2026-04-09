import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../Model/Message Mosel/message_model.dart';

class ChatProvider extends ChangeNotifier {
  List<Message> _messages = [];

  List<Message> get messages => _messages;

  final String baseUrl = "http://localhost:3000/api/auth"; // Replace with your API

  // Fetch messages from API
  Future<void> fetchMessages() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/message'));
      print(response);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        _messages = data
            .map((json) => Message.fromJson(json, isSentByMe: false))
            .toList();
        notifyListeners();
      } else {
        throw Exception('Failed to load messages');
      }
    } catch (e) {
      debugPrint("Error fetching messages: $e");
    }
  }

  // Send message to API
  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final newMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isSentByMe: true,
      timestamp: DateTime.now(),
    );

    _messages.add(newMessage);
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/messages'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(newMessage.toJson()),
      );

      if (response.statusCode != 201) {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      debugPrint("Error sending message: $e");
      // Optionally remove message on failure
      _messages.remove(newMessage);
      notifyListeners();
    }
  }
}

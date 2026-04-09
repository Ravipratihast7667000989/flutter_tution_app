import 'package:flutter/material.dart';
import '../../Model/Message Model/message_model.dart';
import '../../Services/Api Messages/messages_api.dart';
import '../../Services/Scoket_services/socket_services.dart';


class ChatViewModel extends ChangeNotifier {
  List<MessageModel> messages = [];

  Future<void> loadMessages(
      String senderId,
      String receiverId,
      ) async {
    messages = await ApiService.getMessages(senderId, receiverId);
    notifyListeners();
  }

  void listenMessages(String myId) {
    SocketService.socket.on("receiveMessage", (data) {
      messages.add(
        MessageModel.fromJson(data),
      );
      notifyListeners();
    });
  }

  void sendMessage(String senderId, String receiverId, String text) {
    SocketService.socket.emit("sendMessage", {
      "senderId": senderId,
      "receiverId": receiverId,
      "text": text,
    });
  }
}
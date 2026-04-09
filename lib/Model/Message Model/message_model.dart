class MessageModel {
  final String senderId;
  final String text;
  final String time;
  final bool isSeen;

  MessageModel({
    required this.senderId,
    required this.text,
    required this.time,
    required this.isSeen,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      senderId: json['senderId'],
      text: json['text'],
      time: json['createdAt'],
      isSeen: json['seen'] ?? false,
    );
  }
}
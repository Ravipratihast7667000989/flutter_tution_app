class Message {
  final String id;
  final String text;
  final bool isSentByMe;
  final DateTime timestamp;

  Message({
    required this.id,
    required this.text,
    required this.isSentByMe,
    required this.timestamp,
  });

  // Factory to create from API JSON
  factory Message.fromJson(Map<String, dynamic> json, {bool isSentByMe = false}) {
    return Message(
      id: json['id'].toString(),
      text: json['text'],
      isSentByMe: isSentByMe,
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
